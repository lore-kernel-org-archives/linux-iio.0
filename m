Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455695;
	b=wGKEtS/vLOgF733M10WYVR8t49Ha/UA7ZjIJx/03kbSB8FiWprx0M+wJy8xqz+cGUPe5
	 axt/T1UP5DDIcZJOYK3ARs7MNXkFN760MyJxs77qjNHdg+u+TbrkB/lDHFinR9F5xsITP
	 aT7F4G0P21flq1U7ax9cX/NujAYfyi7+buLJI7XgUOEfsEBKhGFxVhCvHD16BsbyW93+L
	 WKWjU22taamP3+UE4pxohqx9k9nfPy1eByI0S3BisD/JtwF/5gfE/4Ax2vVrPSZdBTr3H
	 DqBYPjPVgM7CYVF0zTeE9ZMCX4WsbTawnZsDH6r04RxyBGi3ZX3YHuTb+vg2yh5YzdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L0RA/LmzO/cN9fwTYbIrQrc9Hiket+GXBLvwBr6PKQ4=;
	b=tjk99HJr6jfQ8zK/T1bqeLwhrOhW8P1CyXY+WbZEeM5z6Bq+Xq2lPljnVlD/0PupLMLi
	 LDctGyrkPPvniNYcp9CxGI1ETwqteF25rJjh0pUXWuvuZD18uwweD4xfNH2xWFRc5j95M
	 I9Yg+LFBrUy0FuK3y/PgqsqhnLvyPBnWINHQmDIJI53v1futs+38qE2qPp90t7EYK7o3e
	 V5DZq+IM2aYdWK810QhWVyLF7pYWKThW/52DKZjBPiWtil6eFAY/p9+g2jB0kz78cCJur
	 1VRRrC3jNwL6den8SiO/7hEf15iSFoJcYEHvckMuEqQWVlhB8KwkF7Ze286/GAGyPtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iuMUWpwD;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 333CD606A32F
	for <linux-iio@vger.kernel.org>; Sat,  5 Dec 2026 07:28:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 333CD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iuMUWpwD
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-385d8a00598so2372731eec.1
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 23:28:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455694; x=1797060494; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L0RA/LmzO/cN9fwTYbIrQrc9Hiket+GXBLvwBr6PKQ4=;
        b=iuMUWpwDSQmdYkDmFGHCKjyICEzLX3RuDAZl6FAFLEwxrVk1F45oYjjk3E4/duYHXK
         xEDeCnYxztNXvXghTgymjPkX2ogKrLSFuo9m1T1a/865jPgD2LsRqN6/70PgnfueX1X2
         f2RCgRApjszn8MWNEp10rWzaJTNv3MQCoixHZj8G4Hc/7LsM5ncrhvau6qHNkyGVZmPA
         ORPHJ4Bu8Dhw4bHduVV15KVb8bvx1l7BuGnWidfzmIw4OKIQSCuyE9JfwD8l4Jon6RdG
         lWlnTdjDFYFwGMGCI6KS6JaU0jp7IPHC5NYD420LokN8Fhhh4kibXCCKt0RG/TUGC92o
         jvvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455694; x=1797060494;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L0RA/LmzO/cN9fwTYbIrQrc9Hiket+GXBLvwBr6PKQ4=;
        b=c5AAxRITpZ+rB0yUQ0kyPvCp5DxWjcTO/W6Kt2cD/RpvNx7GY3TlszKy8N7ss2BnWy
         FXPrfK0eqpPw53qM8b0SAuEUCcxMKroiGlsWrf3Q5v9rQsnfN3SgeSDIbe5ZwmPmI3LC
         XtMBHYyWig+kjaHRj5mppEZ0aC6UQH/yJ0VDlvscpH4sfibWutQWdrMB8298e0Enh5U0
         LU32PvANXxPW1dhoPGPbTld8WKHqiP8HA6ViFmwUUL30DnORGCseUlvw3xz6miqPxwI2
         mvwEWDRe3JwCXmBntlE3TuVQux6IYZiAifHyesm9dWTyoXkbWBRaMt4Sn2GsH0napPbo
         sG3w==
X-Forwarded-Encrypted: i=1; AL+hErGt04hHDmAk9K2SQirFUOsKBa12Skgvmrm5Xpj+L2ce9guy5GF3lyF5Cy4SoRrXc03+4CV4q3ea16I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWfazvfqvoFndL5pXJKzT85Ptbxh/6rExxboFtMfgjnhSp3dMG
	mJOo2i4WTreiRmwtPW6uQrhGXxGvw/8fiRLB+HQajQCkvmnvmHLDdJDl
X-Gm-Gg: AZFdTZcA/p9MGokNd0nik5V9xEmulQ9OvsQgBMPGHYaqShNzOBBVxJRMSGiCnxo+gc2
	D/aI60p8J51CYMBwatk6xO1+9RN8nW5sb0PWBVLptbDSxKamvZj+7S++Yofnv9Tp6se/YZrF9B2
	WddrjxWn30vQHeMYe4UYlMHv/LziRAKDtfsewWRaPSzyh2eKFwBY2On/QfkX106FejpmqO1p+2x
	YsuHYOGiz1Yp98V/V1ttpbzVmFFNBiw9EC+O2EZpjU8ADnqhqz90xaddlkOLXbLgBXXOFruEaVR
	q9nv/eKmfvddGN/Uwr7HOKAEyS/9vw1/jInibLpgSJ9tsdxkMqPOueBGHIIvmRATDegjXEPQx+B
	GGmpYk+B518OSS33jxu3IdOLuUUnebBRZ/UTSIgEXiaG6fnhaJ9mdrEEkTiWMRKauv70DfmMXuh
	1XzvaHI7RcdMPHkvXmyH00K7aQgxPORcnQtuIG+j2RSYhhWs2pg2uMa7r2Daa5NY4y47hpahS2x
	LA1VK5FtoQ7moxLgBr/rGiuiGYoqz09jS8WB+eZ2iopqdvdCkA04mPLXECPO7d3yebOZk2UysOz
	BRYvE9WQuzzjdB10aPZximh73t4CXclvew3iAaj1TU95GlpFzfEC7MHEv7AbpP0epRx6ors=
X-Received: by 2002:a05:7301:c009:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-38751fc4070mr3883283eec.1.1796455694258;
        Fri, 04 Dec 2026 23:28:14 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:64e2:d6f4:d375:17b2:cd0e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm17698956eec.0.2026.12.04.23.28.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 23:28:13 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-iio@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux@analog.com,
	Marcelo Schmitt <marcelo.schmitt1@gmail.com>,
	Punnay Sharma <punnaysharma805@gmail.com>
Subject: [PATCH v2 6/7] staging: iio: impedance-analyzer: ad5933: drop casts in clamp() calls
Date: Sat,  5 Dec 2026 12:57:26 +0530
Message-ID: <20261205072727.72026-7-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205072727.72026-1-punnaysharma805@gmail.com>
References: <20261205072727.72026-1-punnaysharma805@gmail.com>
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

Both clamp() calls in ad5933_store() cast their limits to u16. That's
not needed. val is a u16, which C promotes to int, and the limits are
int constants, so clamp() is fine without the casts.

Drop the casts. No functional change.

Suggested-by: Andy Shevchenko <andy@kernel.org>
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    New in v2.
    
    clang builds the same code before and after (objdump -dr of ad5933.o).
    gcc does not, because it compares the value as int now. In a virtme-ng
    VM with i2c-stub, I wrote every value from 0 to 65535 to
    settling_cycles and freq_points. The readback and the registers
    are the same before and after.

 drivers/staging/iio/impedance-analyzer/ad5933.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index 6c795e537942..00ac5cdddab3 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -420,7 +420,7 @@ static ssize_t ad5933_store(struct device *dev,
 		ret = ad5933_cmd(st, 0);
 		break;
 	case AD5933_OUT_SETTLING_CYCLES:
-		val = clamp(val, (u16)0, (u16)0x7FC);
+		val = clamp(val, 0, 0x7FC);
 
 		/* 2x, 4x handling, see datasheet */
 		if (val > 1022) {
@@ -439,7 +439,7 @@ static ssize_t ad5933_store(struct device *dev,
 				       2, (u8 *)&dat);
 		break;
 	case AD5933_FREQ_POINTS:
-		val = clamp(val, (u16)0, (u16)511);
+		val = clamp(val, 0, 511);
 		st->settings.freq_points = val;
 
 		dat = cpu_to_be16(val);
-- 
2.56.1

