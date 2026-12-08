Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740425;
	b=KANiTF2S1Fv2TZsS53T8pFonYKt2IF+A1i1HEH4ESYaqG8l+ZX1qh/YrMM+XvVGJaC6A
	 Woad4L1vIMAXq3Jq98vpf/esoRAKDMXDTQi8cZmXdlKvbeAcpngfOC0K+T8QsrPkOBDB2
	 LJBz36TG7UoQmPa10hmVrjOk9FLRUPSJp6tP1vRFHe/swDqc09pi++FLnlH79RTONr37L
	 kKPZDGDMHDAI96O984l2/z/oGqHzV1mz4NtmSbizD2st8uNhHWYxdhbOmi8ANByc57P5q
	 aUMbp4j0Dvl7yOr+if2mllDsyK9NTZws1h5f/W9XpdqQw550o2w0bfWkBfX0AuamTEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740425;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=XSryPrERhdIwkOUNIJTMg3PMIHBMLE2Wp9diOMQXR3o=;
	b=4IcaFZnKHko6skKjPXZf/7aMP2CNyaJs+ah7ICYy0BlGLlM/Qlx+YpVMitP7qQdacstS
	 /4UQg3SkAycn0yPBc0zgODrXGQyg5cB6lyxcRDeBXlUQvjVsco6gKdSgn/HVutWGFwQx1
	 yHvbKBwm/ibL4Zr1qiGTm4n8WAX4cQ7alhrKozrnzPOS+AR1fZXVewVGzZx2lJJ7VXzJM
	 teQi6u0oKDN4ImVPj3wdyLvbdrld8xnF1V/sPFUUH2o2pSbzH+u19aCkxbSJe44tULr6L
	 F7uo4R5VoE7ju6rzKS9S2wd1bcXNQhMA7F1xiymRC5Nt+4Aw6T4dk5n4xFofxqPrcrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eastwillow.dev;
	spf=pass smtp.mailfrom=eastwillow.dev;
	dkim=pass header.d=eastwillow.dev header.i=@eastwillow.dev header.a=rsa-sha256 header.s=fm1 header.b=rinTUe0x;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2BTrjRYe;
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7328606A330
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 14:33:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7328606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=eastwillow.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eastwillow.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=eastwillow.dev header.i=@eastwillow.dev header.a=rsa-sha256 header.s=fm1 header.b=rinTUe0x;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2BTrjRYe
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 06C571300A61
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 09:33:44 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Tue, 08 Dec 2026 09:33:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eastwillow.dev;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796740423; x=
	1796744023; bh=XSryPrERhdIwkOUNIJTMg3PMIHBMLE2Wp9diOMQXR3o=; b=r
	inTUe0x7tdNLvv0J5K3+7bnTU6cdTQPXqtY5/enclasnekSEO1NZbwaFWQAZexD2
	4cEt3BOZ6jWHKGSW9K6Y1DspN5Dm12Bh5//CDLw0gqRpHui0UnJaj3Mbt63aZ2QV
	eIvY3VHzGDPRRY88a4IXfyD0XW8PGYVwY+q0GydJ8o4guoEU3hZGnwCGTX/ZMdTO
	Pe+4zV/I1q6aEgOP0TtM/x4Y3qt3ey6aNHGONwcirEpQaeZE/22AjaH1ZCq1Yn/U
	mb4q6qkh3lSZ+Rw0onAJBVXGLYdcrxVs/SMjPjsUZqE+ONCGt37UJFr9vnDoeFcc
	SnNAWJ0MpeH4aghCYo+Zg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796740423; x=1796744023; bh=X
	SryPrERhdIwkOUNIJTMg3PMIHBMLE2Wp9diOMQXR3o=; b=2BTrjRYeOlIz3OOX7
	urNuIXqHM8dtG0ya6HX/csSoASXBo0jVUzdBbvfx/ULkSDJ3yeSKuz8M6lC+zYAP
	jknfWmOrxI71MGi0sjWaL4ozXNMi9jBK62huqCuwetgv8mrfsg5tKCZLhu+kwLFz
	pMDjrlBuEgnNNZEonV2TiUaN8nJP3MlQUEfS/uUgCvlhlBRHOyhK/QZMo67ZpvCh
	HCpsfjhJ4D6aQY3k39fg8aiyhtr7+n/MgcH0ptOOG/8k8k+o6PptsWgkwqf7ExHL
	3k6KauBLzKoO3tSJru/aZgKPy47H0wdEhlP6p3eo8MPql5+takMXRN/+7zy5BP3C
	v3nRg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=eastwillow.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796740423; d=eastwillow.dev;
	mf=PHl1dGlAZWFzdHdpbGxvdy5kZXY+;
	rt=PGxpbnV4LWlpb0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:n3StbLdSSGA8lRw7tzGGaDiQzGIOSjnV8/S1DwBNeE/5nTU
	lFPOt2ShVb0sR2GPOcZTA16mWk5fCMBoHMr5L3SyJL/zZWiz9SQ5GG2gnpFVBCaV
	hnYkZnd8iQDNPhfD8m/PG46qmshDfLRfMUrP8SG7C2p3eulUvFzeV0/IfZhqFXVh
	Lcs+29KKsKNy7RjzX+8rcjuxwXRpa7LePP1T0ABea42zTLzzXI5S4Gw2shVAVVuj
	TXWejESXh+uIK/zcjp9+meotI6N17P5QXh8Yi5hggUGATbuQ1B55IpUR2Ox/sbsF
	i8znzibIur0WQIY2eOzudtKv2iWGqe19D9fCeLg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:fXf+F34dbRQG+X7lxTaJXJnDU0nIJDjcXHki2yfUNoI=:19BfPEMZLHRh4WR782eV5VLtHY7ecu96ykfvjXPo8+M=;
X-ME-Sender: <xms:RhUYa_481fkG6xpdrZ0tjWfGZJ8WM4Pd91ZiSU5iTywhgz5j8Pf2xw>
    <xme:RhUYa53hS4DpwH01Tc6LHMzrQe61TmcdS8gBXMjYdxW7GLG95WEW6mit-CiV08Fo5
    I0cv5VACW_epUeYrVgFXJ29vHCuzkTzmaHcRY9HnPAiSAfpdYx48D5w>
X-ME-Received: <xmr:RhUYa6tNPnFoXf-MFa3sr4knefmD1PVGie4QoedidPb-m6j_1nJ9wxv282Z4yBbeINH18ybNprS8iozEH-06rE_XFSxngkRegv3qZSI>
X-ME-Proxy-Cause: dmFkZTFSM+itOSYKYef42ufotxgpVypLHgk+ZCdtYhZGqRyXKJz7eZDTVQCeVJvYla7H9V
    BRm8L1y+xc82h4olxODhng+HEuI7Mkv/OQocNXUV0LNOvC83uqMvTl7U7fQ9AddvkLlzF9
    g/QEjAyutr5ZPyNGiz6RhbCk3Q69UOR+lkueKpzFHLy/Mp+EV7qMEt2uvnWJP8QKoyJh8u
    kyYq9+MQrKHq245Tm8EHb6APaEngBPX34DYpSiTgoTDkPqQDGHHQEeo6iwoBjnVfeLLayz
    ou+C1jsitbZmWFrpgpUHsemGVGNsFEAUhjfYp+EqDh2z6dnAinzgP74v83M990WFnLw7aE
    RoKVjTBf7KHGPMJdyY1geOSZjp0uY1h9fCpW/Ax0Ke+xjQvpYei9nr9k22tVvSde9bcMBw
    SVVP4rzjIXDu4Zo60BXr+t/jig7VI9+0pljfTKuPMXLnDlxJ3UuunnX5rDVClkHiMsL/xe
    5Rrrqz4pmjvsRthkpSZ1vNFnLqz2deQDT3UpOeCVZzkYPPrw0hImE8yJXp3zaS8UQvSwOk
    G7IR05Ia//2LLUouzSjwiYiyQL18pMGdnkJ0UV+w2nlBbNu1xQZFsAITRoa1N2tqwluFY3
    /gjmyB764zrwabQoujPZSs+u8DyNRaMWeYyCmYt7M0SM8yb7ap9dnZMF1gBw
X-ME-Proxy: <xmx:RhUYa_5plCaQcTgU3mwHm-s8vFNk6FhSAl3WHaPeKX2APTueRirIkw>
    <xmx:RhUYa2dRmodiv5icQo_O4Y3Oe0OKqY2PpB2VH57OE1ZQki7q4W5Ftw>
    <xmx:RhUYa8wZlzYn45sfRf7P_6B6cRSEQa0RveqkXJFsWndwZsriA8mwBw>
    <xmx:RhUYa798OSPeWFgGDvRWhS4rscLMXMkm8r8kqaqs2u_y_KWtgQexww>
    <xmx:RxUYaw5QKim7qUsBDEl1KcSgYBPTKOZFP_8sG4MWBy-iTlB7Du7wRtJ2>
Feedback-ID: i2ab64a9a:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 09:33:39 -0500 (EST)
From: Yu-Ti Kuo <yuti@eastwillow.dev>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?utf-8?q?Stefan_Br=C3=BCns?= <stefan.bruens@rwth-aachen.de>,
	Arnav Kapoor <kapoorarnav43@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: [PATCH v3 1/2] iio: adc: ina2xx: Fix 32-bit overflow in delay
Date: Tue,  8 Dec 2026 22:31:16 +0800
Message-ID: <20261208143119.679788-2-yuti@eastwillow.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208143119.679788-1-yuti@eastwillow.dev>
References: <20261208143119.679788-1-yuti@eastwillow.dev>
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

In ina2xx_capture_thread(), 1000 * sampling_us can overflow a 32-bit
signed int, e.g. on INA226 with 1100 us shunt and 1100 us bus
conversion times at 1024x averaging (sampling_us = 2,252,800).

Passing the overflowed result to timespec64_add_ns() sign-extends it
to u64, stalling usleep_range() and hanging kthread_stop().

Fixes: 8ea2a6386951 ("iio: adc: ina2xx: Use a monotonic clock for delay calculation")
Cc: stable@vger.kernel.org
Signed-off-by: Yu-Ti Kuo <yuti@eastwillow.dev>
---
Changes in v3:
- Put timespec64_add_ns() on a single line (83 characters).
- Replace 1000 with NSEC_PER_USEC in div_s64() for consistency.

Tested with emulated INA226 via i2c-stub (1100 us shunt + 1100 us bus,
1024x averaging) on RK3588.

 drivers/iio/adc/ina2xx-adc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/ina2xx-adc.c b/drivers/iio/adc/ina2xx-adc.c
index c412f5ed46a1..8e36ad0dc0db 100644
--- a/drivers/iio/adc/ina2xx-adc.c
+++ b/drivers/iio/adc/ina2xx-adc.c
@@ -840,9 +840,9 @@ static int ina2xx_capture_thread(void *data)
 		 * multiple times, i.e. samples are dropped.
 		 */
 		do {
-			timespec64_add_ns(&next, 1000 * sampling_us);
+			timespec64_add_ns(&next, (u64)sampling_us * NSEC_PER_USEC);
 			delta = timespec64_sub(next, now);
-			delay_us = div_s64(timespec64_to_ns(&delta), 1000);
+			delay_us = div_s64(timespec64_to_ns(&delta), NSEC_PER_USEC);
 		} while (delay_us <= 0);
 
 		usleep_range(delay_us, (delay_us * 3) >> 1);
-- 
2.53.0

