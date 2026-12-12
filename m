Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069866;
	b=GH+47vYHJMX1vcZg+yzlpF0s8BIqVCb6XYFw4tvrLF/4x8cIibyoJfBoWJ01aFSEBN94
	 m2LS73vAysZxQYe7mkw1PFj+O0IaZWTgETS++Zpp45+znvxd6HPxpEhnxfCHdtnivUzhP
	 roo0qPwEAtO48V9Sigi1JiKZYrMvz60Fn16okWh4H3+geDW1g4PL5/fixVfrjYuxR/cmS
	 c6hEwHb9H/QuBJp/WkM21mmsEAM3Rnq+AF83issYOWnSAfhscrOjKp4v2R46YvtZrMuFL
	 QB76H4CEfdNAnk5YugPZc9+8K/gr1yhtZ8ti83PLGxHO3FuFLCGc6yQcwgesReIZRvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DqH9wOA6F/JNZiMPWCwE7ZoM9VFRLMGORHNDHbr4C3Y=;
	b=awa5Kzc5sm3jwtFq3W0l6/GCzEbBOi2Wwn7MI0aZ/UaUIcp4LQ5iEq5UMJp5yPrGgTYB
	 GQU/+aWV0b9XB3PxgEXl4Cm71XbQStkXC2RsHv6ZGByCn7GCm7rc0QnkYQoQ6QrPgl4gZ
	 hhmR78dL4cTqMg9xxht5z44xP7EUCYPfojiNRmfZb2RWqgWC553m+IIC3pUk1Xr1tZdnl
	 oBWNXVhJ+g8K/fqZMVWcC8Igu2NmfkHAjaDvxy06ih3ZFatz8ztxQGNunmC3+NkxeJgjB
	 FlYI/grNiETF1eO83m/YAD9bC1bsxzBW2ye50TPfaNWulsD/8hnH5CVO/jL8xHoLh6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VgmpbMlK;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BEB1606A31D
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 10:04:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BEB1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VgmpbMlK
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-385c497bf94so3295305eec.1
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 02:04:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069864; x=1797674664; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DqH9wOA6F/JNZiMPWCwE7ZoM9VFRLMGORHNDHbr4C3Y=;
        b=VgmpbMlKTdUg48jNnUuBVJGUCaJ7NuWrUY0cbGuHLiRsh4qM2t4K40svfW20Xr3ytV
         /q2/ZxolNumlPTp1Vs6LJXlLpsEvPgiyFPsY7vqrEGMSNwExZW0qcWibGhZrQI8TrKU8
         CEfsDk4Ar4XAr1yzICeGd3jgyDaKGT8S6VxEOMXZrn7VDTPGQfJT9+XGWgD8Ghqu98jp
         hesBlANiobtTh7Tld93cc688mOY5e7LXMaQWm2fGDuVJS/cRfnyrfGITvN7T1M7Btj5o
         TZWhDuB1ZsHNxaDgR3IEp6bGF+1an25otsTV0GqnnUT/0jJIUxcYR2mHhN/AdNXv1dkV
         H+ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069864; x=1797674664;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DqH9wOA6F/JNZiMPWCwE7ZoM9VFRLMGORHNDHbr4C3Y=;
        b=pJHXSaaHv1PHbq2JSgGurE5NxjnBFQYzNdsw4z2xfDHASOEc0DMebicpf1b+qUTM5b
         /D+pRJC4st6/mwQoQtUMsEClhG7JFyoEajY7sjopq0a24Oou1VQQtUCMGR67JP9CyOll
         0OOLB3gICch/elugJwdUlGaQ7/SIbvPe5ePUvLNPvZId/7jko0ozq2LRg8RtX9RTmKYR
         bYFiRsJmw9Xx+zMRuOJ79R0TH1vUV2MW+3Ep1r6UxOlQB8J5BHBw4Vgc4Tyr2k6oMtXE
         CiVNB1gGHed2YhalOvL/vWAY8bedRNit8n1eYOgQiT6MnoArpIkd1ubhbRVnSlaw0gZX
         yF1g==
X-Gm-Message-State: AB4q+uEzr5tKwxP5HZgxSLtR7ZtqC8GIzUuP4FibyQISMeBFaG4H3BXA
	4G6ilt0NDMetK1BAtR4TMVFa5Zm1Q6V333lh6H+hmE2S6XCc02Y5GBGC
X-Gm-Gg: AZFdTZfhHchFzlQN2brkH3UW72rkDeSpbvXYrWPxLECYM63Ht6xiTUAzVY3SqU+ClNr
	eiv4cuSCij8O/SmdLaWApqwLbikmCJgJ0fnqY9L/34IYvNLghXVHADawGmNiqJdvGZ3fzRzNZOC
	Kw9YEq2EiE/vwMImI5KVokBZPHu36tSGR/KtID9J9q1GqGIf2SXLZwTqNm/ETg3Th32+GS45aXQ
	9+sqg8f02ZucAbK1djZUCNSrQFU/O1VSVqE0jJ88S+x0bzYwPsnBaT/LrZ5jic6Ow6iOkCbjT8U
	grW4XuxqnBTDcF7P5wxX86nXO7XxisSLSLmugDxEgqikD2Z/cz7krcW5YW4WwWniO+GOSw0oe7W
	LCe3wKgwnyikmtFUrmRUXO8TEHHCT+Yzmn15yRNKg2s6H8s0jNA5IjtA3ojIIlNBl5n6lAAzaYz
	chRRSbSNa+enTlxkyEP6JV8G2aemEn8b+OxyO/WNVo00sg0KYrjuQFqSjd7NQh8zmPfvZwPSdfs
	t3iO51/La8jtaCG6Dy1F6HRUHoE4aNp/KlWqMVGfvvxzBlKeErpSQAE52zyribLdbYnILn6AFNB
	a5JKzbbRqwt0mt1jQhO84BoI+JTHazkBqTKfoqLl
X-Received: by 2002:a05:7300:5410:b0:386:a1ae:6762 with SMTP id 5a478bee46e88-389f63fc98emr1506566eec.36.1797069864263;
        Sat, 12 Dec 2026 02:04:24 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770695csm5513496eec.23.2026.12.12.02.04.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:04:23 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org,
	Kevin Tsai <ktsai@capellamicro.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 3/3] iio: light: cm3232: reject invalid calibscale values
Date: Sat, 12 Dec 2026 10:02:52 +0000
Message-ID: <20261212100252.119056-4-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212100252.119056-1-vineet789thakran@gmail.com>
References: <20261212100252.119056-1-vineet789thakran@gmail.com>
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

cm3232_write_raw() stores any value written to in_illuminance_calibscale
and ignores the fractional part. A value of zero makes every lux reading
zero. A negative value is converted to a large u64 when cm3232_get_lux()
multiplies by it, so every non-zero reading is clamped to 0xffff. A
fractional value such as 1.5 is silently truncated.

Return -EINVAL for a value with a fractional part, which the driver
does not support, and -ERANGE for a value that is zero or negative. No
upper bound is needed: the largest product in cm3232_get_lux(), with the
shortest integration time, a full-scale ALS count and INT_MAX as
calibscale, still fits in a u64.

Fixes: b84894c7f088 ("iio: Added Capella cm3232 ambient light sensor driver.")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 drivers/iio/light/cm3232.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/light/cm3232.c b/drivers/iio/light/cm3232.c
index 740385480229..f3703c8d4e63 100644
--- a/drivers/iio/light/cm3232.c
+++ b/drivers/iio/light/cm3232.c
@@ -270,6 +270,10 @@ static int cm3232_write_raw(struct iio_dev *indio_dev,
 
 	switch (mask) {
 	case IIO_CHAN_INFO_CALIBSCALE:
+		if (val2 != 0)
+			return -EINVAL;
+		if (val < 0 || val == 0)
+			return -ERANGE;
 		chip->calibscale = val;
 		return 0;
 	case IIO_CHAN_INFO_INT_TIME:
-- 
2.43.0

