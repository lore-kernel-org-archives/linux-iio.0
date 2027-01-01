Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798823573;
	b=Jej42FUUVKMRhLQOSMxm5oHrI3OTUnEBFDzCTmc8DU0YomeCUP6o83eeUmIdx47B/qFR
	 EFLAJ76SnD4CEMLeJuphcWvzcRbmm0yisDPWC6b9+mzpRoKVmUU/Xb72PW3yi7U/IlKBY
	 J71eSHxeWfXWyPng0SjhDCaIqJTMDw4RUunvwbWihP8NQlG4wOQ/S0mpibCSM/0Y8uxG5
	 Ax5BdHe7aHtDY21B42jxBWKoZE+EddVI5giPqzKDCmePq566szuX46Tx8iLAEVL821gI2
	 VK09YfWzpB6qftTxN7r64Cct7LEiz0wQz1ZHTu2DtaleEr2oe1ROAzaMHXCFD0CkN/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798823573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k5/vgUNuCkCGB3LlcUlzrBhfACjCvcepe6/mhWEFkLw=;
	b=rPTgoaSw2YpjSPYHK6lWMAEq3hkRDXcoXZr6xXkTvDhqFgKjUUxahnhIyr/JUoFd0OyI
	 JxHQamq+mFT9d1H3R2hl3WG9ZOMPz4yZMfA3i+qLSX70A7jWroepVV97Fbyj/kapXvDla
	 ziERU1QlUJES001Ebeel7aEGbrku8a8Egy7fnQ+wD+NXkCREcza875AUDeBKkn7U4AG28
	 oMiZOYf0x9nszjmBd2EZrVK6x68rUyCz5yykFGR/XjrTFE9urwVnLuwDR8pQ4KwDdAFD6
	 oGDPYYxOXcyBk1hJx8+BWH7fGNxEWtA3qm6jjZ2tI17PclJs3nMa+/qsQ/bVccIqiwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vK3+PqeD;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBCBD606A683
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 17:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBCBD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vK3+PqeD
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f7607efdb3so78264395ad.3
        for <linux-iio@vger.kernel.org>; Fri, 01 Jan 2027 09:12:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798823572; x=1799428372; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k5/vgUNuCkCGB3LlcUlzrBhfACjCvcepe6/mhWEFkLw=;
        b=vK3+PqeDhUQR84yAITQjlnITHr3x1aSXYqLQqJKaB/TEq3HsMCJcCl7iXlbeNpMEvO
         Pc+4b6bEVl6ZQpunGNRAG0WPdZfxHQ4O4rhvuYhSOySi868DpuJ6HiurEVHrGQypK0pT
         Ir7F4QKIo3etrUTJNVkhKASE2EOOrbkBc7IHmeW6WfGw67Ng6feyqgQMeUy+MybUBUT7
         wPSbsrSQR1i+EBmXWbPpBbfC8HKFfF4pxzBBelp7pr3/S0cPVzsCns3h6IB/VeoSzuCR
         ahqaOl0nzB6Yq1TfQOb6JJzrGl/b6k99ltjagOBnbg1cnJ6TnTUBkhBQ0xfDGQDInjdB
         HZDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798823572; x=1799428372;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k5/vgUNuCkCGB3LlcUlzrBhfACjCvcepe6/mhWEFkLw=;
        b=mT8THn8CvbUDVu6ea1P/ownxaOWS42HXRA0l9PaP7AQbBS7BSNIoBM6LQJEq4NelQl
         3w1a58c22lHdTBZ9ezojoNV7rUyMZ5SBrW9xtid/iOLPhhKGP+QnnsX1661ISLYQ320i
         eT38NLlkhp0E7mmow9D5/sRPcAtMeJ1BrEvRYtjXWBDvoYUIBKbriT3iZSiZeyCVXrpC
         3Uc8B9hic/TapgfH7QO6ysfHqPA9ELj7Qd36tPbVmKtKFPE7+YS7SchXqq/RGsELMjuB
         C3d5o7sLu9MKE3TATlLkYc4jbps/J2oJ8TV0ERxUshhGibz/ZZZ8y7beiIJG5qrOXKOu
         w7Tg==
X-Forwarded-Encrypted: i=1; AL+hErG/5QX6lGCH2ti9MA8CTMax45LIBf+FzBiQlU1sk7CwVkcjhwgBbIe5i8CGipbvWO1LllgLEJvamAk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCJSJHmlwkI4LDecjUsJIbCh9/Sl1vsTKsCuO3KgwrRFr0DnsS
	gg2UbY2MjWV3XYmelinSe16qoStVDSVwRx2hY1LeAYiOvmM/ytzeGVvM
X-Gm-Gg: AZFdTZeSctrK9i5g2Ku8KkZR7Lt3i//Yo/8VhZ3Z552tKr3N/4Ct5cozz3AgrKJvCZM
	tlk+UdLSXDinyl9KkxuC5aPhT12s5/i9tpZjiyLOpvq0NvkPkqeuG8fLVyYdOvvThVs3YAOJAbm
	oCINUfQ4WMyLVCv58Hkx4c0vxtoWchePLzd3QrO4EYCgo4U7N4ffnOmBPIflPPqUfOFviSdITdR
	Qo+/8OTgkurLJYp/86xuhX/5KlX5ascRBR4Ny44d0ETy+NwqQUps03TljskmQxCn46kv1NoQcig
	JuraKqn03nYwEVEfxUSB7O0FtqkXv4dXDfHA9MR26H7gxfwFvYdII2EVRZ84pUAIwN60tw4GUHQ
	Mrkd6dte7sjuONm7HDP7WR3SXsU8Q/0CY0G51FuaJvml+kH8iqogFCWZaTq+tEw2oMtfQ0PGRPj
	wHMtGkf4F1kpzYYaBagglrdLKb5BvrC77rFmBr4OCAixX5d5DCBAcBH5gWa1CMwyzCetGJ5CKkg
	6cbEH1ATsBUdqxVZeK5G0/NrazvSifBCkKx9Xmu5dAsx4m5a2WSpTOCyP7mUIND5DHuS+1qfdhh
	F0rwEI40XoOanR2Xhc132AZXlwysLY34JDKW7pEjDPLgEJpfFIURKmI9PznPOHesWFN7iXTaDiI
	Nr3DOeyw=
X-Received: by 2002:a17:902:cf42:b0:2f5:7ba1:2b15 with SMTP id d9443c01a7336-2f772386f2bmr269438965ad.56.1798823572204;
        Fri, 01 Jan 2027 09:12:52 -0800 (PST)
Received: from vineet-kernel.. ([27.7.107.200])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f840ff1855sm89832985ad.51.2027.01.01.09.12.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:12:51 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: jic23@kernel.org
Cc: Vineet Thakran <vineet789thakran@gmail.com>,
	Michael.Hennerich@analog.com,
	nuno.sa@analog.com,
	dlechner@baylibre.com,
	andy@kernel.org,
	eblanc@baylibre.com,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] iio: adc: ad4030: do not divide by a zero-rounded PGA gain
Date: Fri,  1 Jan 2027 17:12:45 +0000
Message-ID: <20270101171245.1083542-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

ad4030_set_pga() turns the requested gain into a fixed-point divisor
and divides the reference voltage by it:

	tmp = DIV_ROUND_CLOSEST_ULL(gain_nano << mag_bits, NANO);
	gain_nano = DIV_ROUND_CLOSEST(st->vref_uv, tmp);

The only range check is in_range(gain_nano, 1,
ADAQ4616_PGA_GAIN_MAX_NANO), which lets very small gains through.
mag_bits is 15 or 23. With mag_bits = 15 a gain_nano of 1 gives tmp =
DIV_ROUND_CLOSEST_ULL(32768, NANO) = 0, and the division is by zero.
Architectures that trap an integer division by zero, x86 for one, oops
on a sysfs write. arm64 silently returns 0.

Return -EINVAL if the divisor rounds to 0.

Fixes: 185f7b6cee61 ("iio: adc: ad4030: Add support for ADAQ4216 and ADAQ4224")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Changes in v3:
     - Use a mag_bits value that the driver really has in the example (Jonathan,
       sashiko).
     - Sent alone, as the ad7768-1 patch of v2 has been applied.
    
    Changes in v2 (Andy, Jonathan):
     - Split the ad7768-1 and ad4030 changes into one patch per driver.
     - Add Fixes: and Cc: stable.
    
    v2: https://lore.kernel.org/r/20261221094625.69396-1-vineet789thakran@gmail.com
    v1: https://lore.kernel.org/r/20261219181335.348114-1-vineet789thakran@gmail.com
    
    No hardware is available for the ad7768-1 / ad4030 ADAQ parts and there is no
    SPI slave emulation rig for them, so this is a code reading fix with no
    kernel-level reproduction. The arithmetic was checked in a small userspace
    program: built with -fsanitize=undefined, it reports "division by zero" for
    gain_nano = 1 with mag_bits = 15 and 23.
    Compile-tested (no new warnings) with the driver and its dependencies
    enabled; checkpatch --strict is clean.
    
    In ad4030, gain_nano = 1 passes the in_range() check and gives tmp = 0 with
    both mag_bits = 15 and mag_bits = 23.

 drivers/iio/adc/ad4030.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/iio/adc/ad4030.c b/drivers/iio/adc/ad4030.c
index d619501290831..7847d6e278b09 100644
--- a/drivers/iio/adc/ad4030.c
+++ b/drivers/iio/adc/ad4030.c
@@ -504,6 +504,9 @@ static int ad4030_set_pga(struct iio_dev *indio_dev, int gain_int, int gain_frac
 		return -EINVAL;
 
 	tmp = DIV_ROUND_CLOSEST_ULL(gain_nano << mag_bits, NANO);
+	if (!tmp)
+		return -EINVAL;
+
 	gain_nano = DIV_ROUND_CLOSEST(st->vref_uv, tmp);
 	st->pga_index = find_closest(gain_nano, adaq4216_hw_gains_vpv,
 				     ARRAY_SIZE(adaq4216_hw_gains_vpv));

base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0

