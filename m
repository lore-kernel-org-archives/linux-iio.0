Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159188;
	b=rxNj4TR6eW77fD7WxUmeZUqW1CAnp6pd7LTXgLjNfWYCM+7BQSFlJW4FZg2EYDXbGOC4
	 rxpHBz90azbuvXlg4Rcs5dnVqLUgUD4xXWNUBNgY84qdZk1/xRnSOmc8MHA/8PiU0ttD0
	 eGabw//8KqbeP99ugpNIU2AbW/y19qETsVLx2+gHJVBlO6KCGndvOBtWRwVil6BfQM+wx
	 T/92s0H7+2LpWcI98HL3qHDG6Wnig+/sM4EHV4ZoPSNCjFUtWZ+LduDqRPvS6VKnHBTrK
	 c4yaUhuaqpviL7b/wA45hsIsoQX5CoA9BWzgmLvMeDO0nN9/ptS4J4z22kLVVIHv9eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XKWKFl9J3I6qIUJXjbLNmWoNR4uoQ088E24EJEBzW6s=;
	b=5hbIBRlF3inbL5aUVbLBBzBADpx2r4K+g5gOfeM0uS5K23BrsZ3ic66F1mmoLgoOlULT
	 ptg/FNuuRKLPJ64U2zKG7mU5XtpPuFk2+qoLV6H79PAvvkSdDMIWNnsuqc0VX7VX25P+Y
	 W2JZbHB7tie0GQLvR5fX38+S+nbZ8UCexDBFXQt9//jEvr2MFLGTO2dtc5EbAW00f4p17
	 oZFb2qpITC3mIBm7/c/GaY3mGRYlLbwNNL8mfDB9PZrIk9QUaTFPGTySSH77uVXMhuQOz
	 XBmi7GV6VTDmtItJdgYaQfCAZDyPtaGKkaQn4RjT8eJuWMYgeFDVQkdO4bNjO52UrBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=thbKQPDX;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 450BF606A327
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 10:53:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 450BF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=thbKQPDX
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386bd881d39so5139976eec.1
        for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 02:53:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797159187; x=1797763987; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XKWKFl9J3I6qIUJXjbLNmWoNR4uoQ088E24EJEBzW6s=;
        b=thbKQPDXfe7zGaE1I2bh9h3uHRQboXF0wWD97FoOX+2LcKIWatDzn9fnEx4hMO5hP9
         EQ4qPkM/BCEvtU81rBeppCZ/bhM5Th3OwqdnwNVcP4ZYTJV3aHz+SU/kwIoy6gJojJCg
         pip5OskzMLjbnjSuIBNbZb27MjRTF6sDFfS8lwadVYQWospuXWA/mBywhhH6kyCr845o
         sDFO3Reb/7WQXm7r7jzgdqeSNFNCNiQs5v+YGoXQcZLq9MCfLC5aYdig0kNjIuBFq8Ng
         qjfcWyVoxoDn/p6p/ZVsYWynEGCag0LXwfL+V/LH0PgMXGWCIdTR8FlSj+MHYzOAvB3Y
         TGdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797159187; x=1797763987;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XKWKFl9J3I6qIUJXjbLNmWoNR4uoQ088E24EJEBzW6s=;
        b=SxoCxQrTZ365KcoJadCrkta5bM/LJKlhnOaEjoj0aZm4JWIXEZnANWcU1yFQKMkqpa
         vCfFeR55VI3hsz9almPXGHAj37Yzxp/YlGw7zqZVTxVGkMCjA2p22rbsJP6WDDzTNoZI
         jVidQpJS8KOU+YQ+UWKm+/BfmvafqXynXYGYyqlHUDGgTOK6L58qfy/LBnGWGpmd2rQQ
         +1iAII4Xqi7sNUUzRzNficqUP4xs4KaeZJuTFqnVcbdDIyJe63UdNowupnstY039fX2N
         PVFGz8UO5VN9TGkdzc59Jj8p+V8flJheqOhvO5z4JQ0FMvCjuaU9itYeUrWiOmK/bwXK
         YWdA==
X-Forwarded-Encrypted: i=1; AL+hErFGEz9CBEk/peuzaXRldBaZMcfExBdml/dXLszBtZQ6lEVbFoWgmBIZ3txmXjcLpOdphg5ua1FFnGw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgUPePZUCjkiFVMYpV13T3U6qTlJYSq5BDTv3A4FLtOlBdijpL
	ddFFTL4D+uf0popX3or0Ld1QW95yEugi3wgXDFnYWVGAZQb6jPc53Yn6
X-Gm-Gg: AZFdTZcZgrCkDIFlGPLt505kyU8u7ecWVONI0yq7/1ojbPhQNnCgpSfEfqUAusdN8YP
	JPaJ0p99mplBfQK+aV04rjxMrC/u4/UCTCfSpMfPGSmKuEAmcxe0BLVPiKWnAM9jPwJ/sEFz+MT
	sIPAdnfuMSGb6IaqBI1iCYV83JPnAGy0zqB3SxagSajLTsi4pv94e6u+XR0Ip4jf9sWOJ/+VT4A
	qrQ/9tJXEkELVM9aDuJRzwbjyVPYVL+tw/tX4kR0Y7ddK6l+RiLDhuSnPTTe0XvRp3NCrM2oF/l
	p+XzfYtHOes+Ii6uVkwD6OW6tYzcaaznUUmILnkOkSNV7gDYyRpZr3b7fogk0q4YZ5gtaSKWtCL
	dFAaSZCjWai0wJGOYwzoZfFTr5Scd0w60yaVXVYHznXRQMhPdm5sJTyr2r+s+eNWU2xKZq+oK6l
	E33vj1RK7JaUxW8VnRl2vh8TNvuR56Tl2JkHYlZ+2qgEBT2ZiYYUeec7Y9l/DKIEk8DXH8G1NWw
	rBh/yM0447H1Fe3hrg9vah3dj/OJQBit2d+TxsEhYPiO5raofY2hQfuVhfFoReetwPjeRAiH1BH
	zDdLuE+4MHSzEGek2bP3+0n4A/B33cnWdvCGDG17
X-Received: by 2002:a05:7300:7c0d:b0:381:1eb7:938e with SMTP id 5a478bee46e88-389fc804f83mr3947810eec.4.1797159187302;
        Sun, 13 Dec 2026 02:53:07 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f6b3385bsm18324693eec.0.2026.12.13.02.53.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:53:06 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] iio: light: isl29018: reject negative and zero calibscale values
Date: Sun, 13 Dec 2026 10:52:45 +0000
Message-ID: <20261213105245.237804-1-vineet789thakran@gmail.com>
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

isl29018_write_raw() stores the integer and fractional parts written to
in_illuminance_calibscale in unsigned ints without checking them. A
negative value such as -1.5 (val = -1) or -0.5 (val2 = -500000) is
converted to a huge unsigned value, so isl29018_read_lux() returns a
meaningless result, and reading the attribute back shows the negative
value as if it had been accepted. A value of zero makes every lux
reading zero.

The sysfs store that the driver used before the conversion to
write_raw() rejected zero, and could not store a negative value.

Return -ERANGE for a value that is negative or zero.

Fixes: 01e57c5742fc ("staging:iio:light:isl29018: Convert some of the isl29018 driver to the new iio_chan_spec framework.")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Large positive values can still overflow the 32-bit arithmetic in
    isl29018_read_lux(); that is a separate problem and this patch does not
    change it.
    
    Compile-tested only (W=1, sparse, checkpatch --strict); I don't have
    ISL29018 hardware.

 drivers/iio/light/isl29018.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/light/isl29018.c b/drivers/iio/light/isl29018.c
index c9349250ecaf..ea18946f9710 100644
--- a/drivers/iio/light/isl29018.c
+++ b/drivers/iio/light/isl29018.c
@@ -376,6 +376,10 @@ static int isl29018_write_raw(struct iio_dev *indio_dev,
 	switch (mask) {
 	case IIO_CHAN_INFO_CALIBSCALE:
 		if (chan->type == IIO_LIGHT) {
+			if (val < 0 || val2 < 0 || (val == 0 && val2 == 0)) {
+				ret = -ERANGE;
+				break;
+			}
 			chip->calibscale = val;
 			chip->ucalibscale = val2;
 			ret = 0;

base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0

