/// UCL NRV2B, the `ucl_nrv2b_decompress_8` routine `XPackFile` calls.

pub fn nrv2b_decompress(src: &[u8], dst_len: usize) -> Result<Vec<u8>, String> {
    let mut dst = vec![0u8; dst_len];
    let mut bb: u32 = 0;
    let mut ilen = 0usize;
    let mut olen = 0usize;
    let mut last_m_off: usize = 1;

    let getbit = |bb: &mut u32, ilen: &mut usize| -> Result<u32, String> {
        if *bb & 0x7f != 0 {
            *bb = bb.wrapping_mul(2);
        } else {
            if *ilen >= src.len() {
                return Err("ucl input overrun".into());
            }
            let b = src[*ilen] as u32;
            *ilen += 1;
            *bb = b.wrapping_mul(2).wrapping_add(1);
        }
        Ok((*bb >> 8) & 1)
    };

    loop {
        while getbit(&mut bb, &mut ilen)? != 0 {
            if olen >= dst_len || ilen >= src.len() {
                return Err("ucl literal overrun".into());
            }
            dst[olen] = src[ilen];
            olen += 1;
            ilen += 1;
        }

        let mut m_off: usize = 1;
        loop {
            m_off = m_off * 2 + getbit(&mut bb, &mut ilen)? as usize;
            if m_off > 0x00ff_ffff + 3 {
                return Err("ucl lookbehind overrun".into());
            }
            if getbit(&mut bb, &mut ilen)? != 0 {
                break;
            }
        }

        if m_off == 2 {
            m_off = last_m_off;
        } else {
            if ilen >= src.len() {
                return Err("ucl input overrun".into());
            }
            m_off = (m_off - 3) * 256 + src[ilen] as usize;
            ilen += 1;
            if m_off == 0xffff_ffff {
                break;
            }
            m_off += 1;
            last_m_off = m_off;
        }

        let mut m_len = getbit(&mut bb, &mut ilen)? as usize;
        m_len = m_len * 2 + getbit(&mut bb, &mut ilen)? as usize;
        if m_len == 0 {
            m_len = 1;
            loop {
                m_len = m_len * 2 + getbit(&mut bb, &mut ilen)? as usize;
                if m_len >= dst_len {
                    return Err("ucl length overrun".into());
                }
                if getbit(&mut bb, &mut ilen)? != 0 {
                    break;
                }
            }
            m_len += 2;
        }
        if m_off > 0xd00 {
            m_len += 1;
        }
        if m_off > olen || olen + m_len + 1 > dst_len {
            return Err(format!(
                "ucl copy out of range off={m_off} len={m_len} olen={olen}"
            ));
        }
        let mut m_pos = olen - m_off;
        dst[olen] = dst[m_pos];
        olen += 1;
        m_pos += 1;
        while m_len > 0 {
            dst[olen] = dst[m_pos];
            olen += 1;
            m_pos += 1;
            m_len -= 1;
        }
    }

    if olen != dst_len {
        return Err(format!("ucl size {olen} != expected {dst_len}"));
    }
    Ok(dst)
}
