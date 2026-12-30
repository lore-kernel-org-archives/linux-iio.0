Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661418;
	b=B/dJxUST+m983xepRmvNVBp2ViX4dy5WrrGdtcrcOCOHrg0S4LUcewo7SWt5r2+cRDQ8
	 h4sKBwSJZfsFLA4RrH4NiklPxqFQXy21rrYV/rrirJ6gBSm4j2NVhk82oMHv/zkTVt/Lh
	 acfehoN1gWTAlPpW/LtqAYsw4utFrm1kGDPdZYc2lzqhsaUYFkEYwn+EKLZ4EjWdfEZKT
	 A59AH7BvsPqelRH4YwivqEBLWivIdjzp4KMjvNO3WVXVuoozpwLIt7AlW/g5R9jc+gLIc
	 TkgwCsyN3nyGetjAIWjUdqh6NbvM+0RgkgKphpnmway07t26H5zIigPHr0+S1u4Dh8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6Vum+aiJIN3WAgxQwlkRwsuZIqbio96cuVWmUcLjIFk=;
	b=lKmjWVDdKXvSIyV4tb7fXTPa2r/8g9M5xVJkqA7iB7/B8DGHZ/j3IUJjSonlG48P6rSt
	 lKwwvQXE45ANojxid1J3WowhP9ZUO6qGL2Y5qML4sbgbVCYCCAvMJZep/O4n2wPEhFyQr
	 rxIoEckX6ZqGjhz/fED9MPqWEx4hSVBKF+eSxIvAmpGdm3GXJ3DhGWZ0xRR5l7Y4biPRA
	 IHI1p7ZtSjQ0hTIV7urEPy5AT1VPb9QQbSjLOcimWijiusvI018+oy4I1oZeu2W/Wib2g
	 ibUNyHV+Rh9G4GaKYqWpsAoRdFxfNZr+YcJdwQTeFf0lcgGUXfPRhQWTV4JbK+jZ1eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UBtt3Axq;
	arc=none smtp.remote-ip=74.125.225.137
Received: from mail-wm2-f9.google.com (mail-wm2-f9.google.com [74.125.225.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3483F606A31F
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 20:10:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3483F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UBtt3Axq
Received: by mail-wm2-f9.google.com with SMTP id 5b1f17b1804b1-4bdd39802fbso18936985e9.1
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 12:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798661416; x=1799266216; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6Vum+aiJIN3WAgxQwlkRwsuZIqbio96cuVWmUcLjIFk=;
        b=UBtt3AxqeTqpdTUWuxR9MV8l4v2Yl+WuCGN7gLYz42DgCjMuwnGfKCCLc1WttVm34M
         mcqD0xE24dJ3COVup43cNn2iYlGHRo6Qy5ZjI3N6ky1kyb218pceeMj8x+lbkSAfxRFU
         5Kr53E56t7aXG4hdH2QkujlbxhDacackKBCT2MimpQylOh/KhTL3V0Hf8ybDFlRfFg+m
         zlOc5LsAO+rHbmEet9fd6sTHm14vN78Lbq708LSEnXD0B4xYhmrzyg3H+sKGoDTA0AK/
         ytREfW+tHc1ilN1LI2vUDxvfDpgYr6PHTTouRPpgMqQu3an4GVHeYv5DtROwEPOTPwD3
         cXtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798661416; x=1799266216;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6Vum+aiJIN3WAgxQwlkRwsuZIqbio96cuVWmUcLjIFk=;
        b=IenrS11itPiS4pttXJIATB9ljB7mCBu6ZgdjtwJeXrX7sASS5gA3KbZJkfsqen7+Uv
         a6B/nCLYn1CR8EuVtIx2zvTRR8qKlkWsGpfNfMsQ/sKk5A3F34QB0aUU0fJr7RiAVWTb
         mhqGMJRgDx7S6RwXcUTBwcLpw/fBRm57Mm1QUUmwf8xe+nPe1mCpj1v9zgyx5IMaJsi2
         P7E2D+TQZDzkLxI+EhxQCTqDxIwxKPWnB+3zi1IOXv2jUjDx+m2w/Ef86wXu/Jen4s7V
         otPGGSpOBuqg/9irww7azJuTB0Q0BWVA1+2yuOFhwEXnQKxCx58G/AvDiGp0XmfWDegg
         SkeQ==
X-Forwarded-Encrypted: i=1; AL+hErHiztin23BP5b2a0ln7u2kdN34b62vqv/FLcIBKV7hMxQX+a82dAae4k3AJnNxVTBX2OJVV61pnsME=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZM6FLxhUOn1xwC4bfXYGl612xHQMZW7KHSiSpgj0KK3T7CGIM
	sZs1xTmTXuCF/mrwxXN7HdBoCCkqW+AP/0i2hRiLasGPk4SuXYYLua4Y
X-Gm-Gg: AZFdTZeOH6JkDXMjIC6kZQ0NukpUbtagXTrTJnyakP4PR5FBn/8/2dQ5k+dltWsAAik
	/5D1smB772SRhn6qIgju1w4Y4gk2yN/am04vVp4QLJBoL9V3W1pJ0i3wHh5RA9lnMJuJWEC6Kbb
	ZLptBP6mftKSuM3T4BwUGqmTGDBVB6sjfwtx3KgzENgafE5iUlkym9P8D+K6S6V2wyTn4724KiO
	T6HFVRyyy0EiCVi9814Mz/KxHztjmMsSfHU48lANfMDELDJP3gS43KvyW/PvYJOjeroiEBdmqR8
	NM/UWdR54G8i1llBxiMPdn31kxuHwPnGjwNPZcLaKFCMcfbGI4FxQQOBjMMx3Qz9IfF3LEK8OLn
	Y943qrgOegZslWra2zdFjg3LXSuRtlcArsJV9nKrSFomdIYULw9HVthAqhJOE/0KWXX6CZrcvEz
	0mvZzwGj48OvtBkD1rRB+blywx0PJo2LB+ciPGwEteSmC2vqm7a5/7jhiUbZ0lxmYo3yQPdu7/8
	byokpJK4+RNmrHWbHps4VWaRXeT2m5Bh5jAtTi7u09YjYm9j8lpX1eytHHuabTxefctFYgPXjNE
	oT6vlWmltZTZ8wT6VqI48KWiA1uba+Li5k7MAAUYtB+qGnQ=
X-Received: by 2002:a05:6000:240e:b0:4f1:559b:4f83 with SMTP id ffacd0b85a97d-4f1559b5039mr26106536f8f.9.1798661416342;
        Wed, 30 Dec 2026 12:10:16 -0800 (PST)
Received: from bayram ([151.250.255.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0bcc1ee7bsm55476317f8f.8.2026.12.30.12.10.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 12:10:15 -0800 (PST)
From: =?UTF-8?q?Bayram=20G=C3=B6k?= <bayramgokdev@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rui Miguel Silva <rmfrfs@gmail.com>,
	linux-iio@vger.kernel.org
Subject: [PATCH 1/6] iio: gyro: fxas21002c: Fix selection of the full-scale range
Date: Wed, 30 Dec 2026 23:10:06 +0300
Message-ID: <20261230201012.1070-2-bayramgokdev@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261230201012.1070-1-bayramgokdev@gmail.com>
References: <20261230201012.1070-1-bayramgokdev@gmail.com>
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

fxas21002c_range_value_from_fs() returns the index in the range table as
the value of CTRL_REG0[FS]. The first entry of that table, 4000 dps, is
only reachable with CTRL_REG3[FS_DOUBLE] set, so with FS_DOUBLE cleared
the field value is one less than the index. The read path takes this into
account, the write path does not.

As a result, asking for 2000, 1000 or 500 dps selects 1000, 500 or
250 dps. Asking for 250 dps writes 4 to a two bit field, which selects
2000 dps.

Return the index minus one when FS_DOUBLE is not used.

The problem was found, the fix written and the checks done with the
assistance of the AI coding assistant Claude Opus 5.6 (Anthropic, model
claude-opus-5-6), operating as Claude Code under developer supervision
and review. The field values were checked against the data sheet and the
selection logic was run in a small user space program. Build tested
only, no hardware was available.

Fixes: a0701b6263ae ("iio: gyro: add core driver for fxas21002c")
Signed-off-by: Bayram Gök <bayramgokdev@gmail.com>
---
 drivers/iio/gyro/fxas21002c_core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/gyro/fxas21002c_core.c b/drivers/iio/gyro/fxas21002c_core.c
index c2feac450..b48dd886e 100644
--- a/drivers/iio/gyro/fxas21002c_core.c
+++ b/drivers/iio/gyro/fxas21002c_core.c
@@ -278,7 +278,8 @@ static int fxas21002c_range_value_from_fs(struct fxas21002c_data *data,
 	if (ret < 0)
 		return ret;
 
-	return i;
+	/* The first entry of the table is only reachable with FS_DOUBLE set */
+	return fs_double ? i : i - 1;
 }
 
 static int fxas21002c_mode_get(struct fxas21002c_data *data)
-- 
2.43.0

