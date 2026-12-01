Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154747;
	b=Yj0ujrl9oRv+QS16xDEyc14AFJSKX77g2MVyrGSoHmjFJrFlRTZAAxdPahYlChApEZys
	 QaIdbUZpcg+MmBhrblezW0xySxclSGwmGFwb1sQNy2M7QynmE8LeInFSPCpsjEbay5se3
	 6UCMTbb1WSNm8jS9pe8N2kBJ//XX5bsLYU2FqA2t2f6xEoGJmnWLF4+UC4o+951rQ85Ti
	 egtf9LWNrPCU5Jj5IwOCFL5B2C3QhAWWGp4Zi9fLaRTZ6KPbHlo6b5rWGvtnwjL6zUa7g
	 5UNNJx0ygVqIxSvGxZPyy8AsulB7j8CMIavftNOqFonjshJCX2Xm9fft76PaQHSWfDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Date:Message-ID;
	bh=wetpn8kCTOqPd6+4ydICjYcMvioVDFaSTdpvdb7yDvE=;
	b=bdObaWNnTy9N+9q/kamDPM3eY5+kqBYK3iH5nWcCJvilm554HfvsQlVJgkLWRqSdwIHR
	 Ml4C4a9FuSe6Be5p6ctfM7STGwpLehNlxKmJBHLtS1TO6/bDrcjJySIvMQXmamMLaE2Bb
	 NqX4Fp340GgoRrMlyc2GNjnaFa0j8LjVsFRi0UB29BOU+gDyvaCeJIYkyE7klZS3C0LdC
	 cLNeLVOfynY4AU+EhjW30P1HWKZgfOqH0+QExRmdybApagsHkjKhKXRC15KNcukdoI7Dj
	 EAtq4Dj0TZ/TgRQGnVpaDWcFjzoC9fsQarkAD8wspJ61+QHGFJAZZr+Q/ZRsO+ZtnJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rizvi.nu;
	spf=pass smtp.mailfrom=rizvi.nu;
	dkim=pass header.d=rizvi-nu.20260707.gappssmtp.com header.i=@rizvi-nu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jHK1zoi2;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E326E606A320
	for <linux-iio@vger.kernel.org>; Tue,  1 Dec 2026 19:52:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E326E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rizvi.nu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rizvi.nu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rizvi-nu.20260707.gappssmtp.com header.i=@rizvi-nu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jHK1zoi2
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-9215934a14cso102443826d6.0
        for <linux-iio@vger.kernel.org>; Tue, 01 Dec 2026 11:52:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rizvi-nu.20260707.gappssmtp.com; s=20260707; t=1796154744; x=1796759544; darn=vger.kernel.org;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wetpn8kCTOqPd6+4ydICjYcMvioVDFaSTdpvdb7yDvE=;
        b=jHK1zoi2yFdSIwMu6v0hRdM5sXHsO/ceqy8b0mtoZ3Ulfvc+pTTphXbOKVjE/H/5L6
         sjz1oMyo3G9BxbyvlKOTxaQV+5mxI+WFlByEkw9qMetecYDm7G7DezbSdaXpEp8Sh5gG
         1ZyfOeOOTCBiuxSGquSNvWDT4AGZt1htVPk5E1VC3B2GAfmqgkpeZse4qvAxp42uIquZ
         BtGwNSavTFKNKpHFtdTBB5yADShFx5hWhspzwTEMNAZi2qkocvGTt1m6oSRRmzX7NMdc
         PzmpdOAftIDixa7wETLivedZCpo9EzFpoJx14KvQpf5yRL8NesEh3ZBfp1z2YgQHYAA6
         Q1RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154744; x=1796759544;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wetpn8kCTOqPd6+4ydICjYcMvioVDFaSTdpvdb7yDvE=;
        b=sYwM4H4jP0jkl88jbNznUpv8Xk9+vf8kb1XlzLUP5z02Me9oVo0Fh9TJva/rT6jnEL
         66Oo1XZHJCCQJtKw07C48w337FDrkPQOy9+PeI+pDOw8mxljvEQrqSyokYljBKoSyD8M
         zYtdTIt6KNEOulEXeFUyNqspRDGF/Ozy3t83GWhfl1rFB6sBk2AYF0N4qAg4TFBS3pLT
         Jta1jQSaXt0smsluqDAWz23IjNvv7Oz4V0CzRprOC0ND4BkDlD+naHHvT5BLPdZ+Y9G4
         nHwB8RpSsXPsUaVwvkvVJLxMWs1P3bde98LUT3l3qj41epBTycyUlW1ELvyMWYYUPS0E
         JjXA==
X-Gm-Message-State: APuU4Z8/4zNNiTvmDfPGpDyDZh3Qnk9w6oXqyb8uM1yKZXaoSqMmwk/M
	lZFBs8GWlWJyc1p/0HE0nuLd+ZWtnijf0OapXPdJb7SDwvwVWi9Byyj+Qd7S7FKBgb1wHPALZhq
	Va8rH
X-Gm-Gg: AZFdTZfVWBDTRa8JnfxKh+ZH6oorkOlo1WiFUi9IKbGCL0fh0vzkrfuS/Mj5HKFReXa
	fWlXUfIpM4mlQWVLIIsjXkQFxU3vgbat0kduL4OZoC2K4/iukNXX/qrPH06fAwowkjbBzvCTQ4S
	EtgiAwNCXgtrs6EMdsqx5bR8uhIV/3qfo7MeVGspJ7aCGKu38Qt/UrnIfzod/opILc8D67RaSnD
	NLGNgkOKXzdz+rT15VWeR6A8cNeFt/1MT6n61YByHhyWA5PMF5vHwRemZUWMP+ixYp+OUpAstlb
	Xhxm/JO+q2Mss5Uutzpz57qyFSR6tD0l66Bx6Sl7dRvE7mULCf0W+IbIPV3LIjZMa159hv7YMi4
	LvfPKuTbuKwJEEgQOTFRtk7EucUFsCUv3lnMiXR6yQC/ZwIHyTDncjilnqlBN5n7Aoa1AhCtYKu
	SE1g+DEg/ASAYWSUKLLQ0KZzSTmT+fS2tQmtR5tAITUa3JLziih9nJh9z0yW/q2I/ZqKi4ipu6r
	hT7jQJTI6/VLLSqZO9W8XpSJD9rrmNr3zKY+gO1mXn8wYS8+WvjujpmbD2xuAsUNg8bfwjUtK7J
	OEzUCZTkEDZa22M6YYJSEskcDT6G+kEbwdjiRxBb9QovVUz1SotsZpWyUziOlSA=
X-Received: by 2002:a05:6214:3a83:b0:921:30d0:14c1 with SMTP id 6a1803df08f44-92134a5d8b5mr734918876d6.28.1796154744528;
        Tue, 01 Dec 2026 11:52:24 -0800 (PST)
Received: from localhost (pool-100-38-3-176.nycmny.fios.verizon.net. [100.38.3.176])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134796329sm328238766d6.2.2026.12.01.11.52.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:52:23 -0800 (PST)
From: Shan Rizvi <shan@rizvi.nu>
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, Jonathan Cameron <jic23@kernel.org>, Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-input@vger.kernel.org
In-Reply-To: <4c44d7f40b820dd1cb78b77d46747d291a4fc5de.camel@linux.intel.com>
References: <179591783777.39.15448655394533903125@rizvi.nu> <a3ecc200f5d706c1436a3437043fccf44f1aeebf.camel@linux.intel.com> <179597320466.39.13133294134105261462@rizvi.nu> <b9ac1fb0e7bf68c915b03f0fca4a56a4412e2191.camel@linux.intel.com> <179597990855.41.2142056846322501706@rizvi.nu> <62dfb2d336378b0df89799e6c944ba4728a2b37c.camel@linux.intel.com> <179606075544.1070896.11410129502695294348@rizvi.nu> <4c44d7f40b820dd1cb78b77d46747d291a4fc5de.camel@linux.intel.com>
Subject: Re: iio: hid-sensor-trigger: unclamped msleep_interruptible(poll_value * 2) stalls runtime PM for hours on Chicony 04F2:B872 secondary proximity sensor
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Tue, 01 Dec 2026 14:52:22 -0500
Message-ID: <179615474253.3247684.5807786149742177755@rizvi.nu>

On Mon, 2026-11-30 at 11:03 -0800, Srinivas Pandruvada wrote:
> Changed the order, please try.

Works here (HP 8EA2, Chicony 04F2:B872, 7.2.15). First read of
in_proximity0_raw takes 4.0 s, two concurrent reads 6 ms, a read after
autosuspend 4.0 s. No hung task, no runtime PM underflow.

But I owe you a correction: the order doesn't matter. I ran the
previous patch and this one back to back with the same debug prints
and they behave identically. The 9.5 s reads and the 0.5 Hz I reported
last time don't reproduce. The hub started logging "control queue
full" a few minutes after that run, so I suspect it was misbehaving
and sysfs was showing the cached value, but I can't prove that now.
Sorry for the noise.

While checking why the readback never changes, I dumped the feature
reports through hidraw. The interval isn't really huge. Report 17
doesn't match its descriptor. From offset 5, where both reports declare
Report Interval and then Minimum Report Interval as 32 bits each:

  report 1 (working prox), 128 bytes, as declared:
    64 00 00 00 64 00 00 00 a0 0f 32 00 c8 00 32 00 ...

  report 17 (this sensor), 119 bytes, 121 declared:
    d0 07 64 00 00 00 a0 0f 32 00 19 00 32 00 ...

Report 17 is 2 bytes short, and it only lines up with report 1 if
Report Interval is 16 bits on the wire: 2000, then Minimum Report
Interval 100, then 4000 and 50 as in report 1. So the driver reads
interval | (100 << 16), which is 6553600 ms or more whatever the
interval is. Writing sampling_frequency changes only the low 16 bits:

  10 Hz  -> 64 00 64 00
  1 Hz   -> e8 03 64 00
  0.5 Hz -> d0 07 64 00

(The 2000 above is left over from my earlier tests. I don't know what
the firmware starts with.)

So with the patch the SET of 2000 does reach the device, but the value
read back is always above the limit, and this sensor gets the write
and the 4 s wait on every power on. A descriptor fixup for 04F2:B872
would be the real fix for this device. I can test one or send one if
you want.

Tested-by: Shan Rizvi <shan@rizvi.nu>

Thanks,
Shan
