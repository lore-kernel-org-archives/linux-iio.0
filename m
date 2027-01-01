Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798768607;
	b=icO+9Sf5DltsB+4PxVI0sNKhYh1gtqo//42X8LNMa+NhEUMtOynv7Yuxcnhmih3dakat
	 mvPbxklCx6CY+ABVzCTCYF/uTgh2JG+LQXwy6nlob1E1NdysKhOPeMYPb93YWmfSS6px7
	 NfuTkb8B/JFAuV57nU+ql6gVlztpeN84K3s/DDGt2eY4Gx62xMIb5rrhW7DwQF6ztcVHc
	 GU3sIIGlc7gSGywVQ/Ggj71sGcTtRG6DE6M3KcSBPdOud0QkG2jE6FMlHKMHiHTLPCf6R
	 ZmL50U41G2Bcq/zJio80vPM47e5jpL9SyWbyeWkzeUrVg6v4n2Nvqyg7K4nYxwZzTKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798768607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DOBDKgqucAEFcEgeFRCcM0+unkrjhrz4jcy9vka0+5E=;
	b=eyAuVRUM6sYLSDDHERIgCZTm9O26kl/4qY52WeBOyDONuVMwX8EVhbRKJGBvwF1qJ/dJ
	 EICu86DTBrGp1kxteOrIKw1r6quBUpZYjrjMD17gi2wT1lOVOvnsqCiqwVKoGszzSCiWX
	 uNce4I3K66EVvjf7EdTfnEOjuTRwHEFazLaCQQ6kJqA9/5XbShZEWMcu8K0fQvfeT8Wj/
	 peptI5c/hQTDryPLI2bnJ0Zv52n+qD3Fz+KF0YaE81TQNInAJTAo0F3IvvZsitftjb9Dw
	 nBkrZmE0RkbwdW4XRo7Zzrs2RrlBUgAkQ5XVTr06kWbExWL0T4ymDuTNa7RnOO71lmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VM+uaoQF;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D7E606A31F
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 01:56:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7D7E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VM+uaoQF
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso60588365e9.3
        for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 17:56:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798768605; x=1799373405; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DOBDKgqucAEFcEgeFRCcM0+unkrjhrz4jcy9vka0+5E=;
        b=VM+uaoQFj4Vhxw6IUkfBeoNIWi8uJQiGWDXsuWERDyE8Z9odT0H3DQKMzo8FORpPj4
         Y1W1op15IzNeXwoeEFpAKbWQW/LQHpu1F+HsZzSfY4HhoOhzw6nTZosVaXypd4l2FtuK
         GeviWd5T3eNMwPP4csXBYHKvnZqOcRSvnXOSDW+fwxIZS0+GA97rbLSrHStugQ9x3CeP
         V2u8IbcCd97dOC5SATWF6166sTMDpwXf/C6BFQYYSqZlUtl2yvTWij6rwjXoW/tClcei
         qCaGg8yuDb/oWy5qeTIC6vCHrHuTrFtV81EX7YZ9aKfAzbfAO8v8ngiRT+BknPFno/tV
         vAmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798768605; x=1799373405;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DOBDKgqucAEFcEgeFRCcM0+unkrjhrz4jcy9vka0+5E=;
        b=X9PyZpRvOm8apqMMy6yaGtiL/8nPi0TotprA109UdwiMzwID98aspl51YXrjzM20Lu
         dVSjwUBIQPhmtEYMLeXsNlENQ5tZZmKSfllA1GYhywLdWMtGeGVtiQE/Gb9sCIjv5AvH
         ywelur+N0zzOOfPZV4U0v34ipd07m1Za1VjuYNdqCGCa1WC97U/wSgXKmg1sLifP7iuV
         /eCPFz7roYPePNJBUEqRxEE+Go5ul3j8XygV/RANCU6RKnk5O9j/Ec3pf/8gEaHDNu9t
         EHc0Ze/rE+gcyvst/kPtGutHFpRv/N/f88bj+eeZ2KzTeGI1nKBMckrTa/CB9xORtlhs
         0U1g==
X-Forwarded-Encrypted: i=1; AL+hErGU/Xm2RdLt0ew9ZGb8DQYR9PoiYbIAIf1i8KLQ0XRC6gBb7QRr+QmfSPwmjuJaXMRxNdtQ5uknfTA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeXC/Jle7pnb9Sp63ynCytwo94YA3uvBidoQZJmR+9WSZomYDq
	GaAJObVnQfdUVPiCJwKZ4DlQVoTE3jRYnnG6R6YZm84k4Sh7ifkiI9s0
X-Gm-Gg: AZFdTZcLsR9yLjYhnfax7Z5mjBPXG4Z0MCVcIuWg/468pUC+0/l7vrMqnlJxjCD/Ukv
	TpHWshBijxaIo8JPlFmhXNIJduUXQGoKN70P74VXQObYuyWfprSkbgJCH0OXJV+LwhW49CPqaud
	su76aJkqSlcXwaP2k9+3f+i8h1B6x6h21P7uhFQYqDVMt2TURvqI2f7k9z226tTy3N4CI8kKTPI
	rus0Kcdp85/kM2VUX9OMl/fV5vGWhW9pkQhWmd2wO06GHviuflBENy6dFMZwVVseG4oBN595KOJ
	ecI9GlaKfiP7WI2BTCCNbFr7uLakUytPKTK9c8LjcbKiLuq2IMYf9fJ2/wXVye0vGbXShQnbB24
	fYU3jtYXXDrPbxJBTEIVIu3wng2ezJzt/s1tnBqxx+wej4AzFAq4OYHZ1+D+WCUXj5vuLDkEkFA
	LcgF6ACk6efD11suZfEcmMGoH2YImaC0oOfYhkqx22/iThC8UWRZNEnUjK8eFvhZQe2Qqyzd3FB
	HSSZG3zO9PKYlfo5it/QeyqC58Z3J0tKLDYyjkPVCp9DOVgEOwDfhQc83E3BKFnXHwcJlpcEb2t
	mCdQHPVOZEf4Hf0PkQUz+HXqWRECWs0rf5RayJQ2okbmMyg=
X-Received: by 2002:a05:600c:198b:b0:4bd:d50f:5342 with SMTP id 5b1f17b1804b1-4bdd50f5b43mr579595135e9.15.1798768605217;
        Thu, 31 Dec 2026 17:56:45 -0800 (PST)
Received: from bayram ([151.250.255.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm1005195435e9.6.2026.12.31.17.56.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 17:56:44 -0800 (PST)
From: =?UTF-8?q?Bayram=20G=C3=B6k?= <bayramgokdev@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rui Miguel Silva <rmfrfs@gmail.com>,
	Carlos Song <carlos.song@nxp.com>,
	Jianping Shen <Jianping.Shen@de.bosch.com>,
	linux-iio@vger.kernel.org
Subject: [PATCH v2 4/6] iio: accel: sca3300: Report the acceleration scale in m/s^2
Date: Fri,  1 Jan 2027 04:56:30 +0300
Message-ID: <20270101015632.1437-5-bayramgokdev@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20270101015632.1437-1-bayramgokdev@gmail.com>
References: <20270101015632.1437-1-bayramgokdev@gmail.com>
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

The IIO ABI defines the unit of in_accel_*_raw after applying the scale
as m/s^2. The driver reports g instead, for both the SCA3300 and the
SCL3300, so a device at rest reads about 1 rather than 9.8.

Convert the scales to m/s^2. They are the inverse of the sensitivities in
LSB/g, which are listed in table 12 of both data sheets: 2700, 1350 and
5400 LSB/g for the SCA3300 [1] and 6000, 3000 and 12000 LSB/g for the
SCL3300 [2].

This changes the values user space reads from and writes to
in_accel_scale.

Fixes: 9cc9806e2217 ("iio: accel: Add driver for Murata SCA3300 accelerometer")
Fixes: 24fb2d3c4620 ("iio: accel: sca3300: Add support for SCL3300")
Link: https://www.murata.com/-/media/webrenewal/products/sensor/pdf/datasheet/datasheet_sca3300-d01.ashx?la=en [1]
Link: https://www.murata.com/-/media/webrenewal/products/sensor/pdf/datasheet/datasheet_scl3300-d01.ashx [2]
Signed-off-by: Bayram Gök <bayramgokdev@gmail.com>
---
Changes in v2:
- Add the data sheet references
- Move the notes on tools and testing out of the commit message

Testing: build tested. Not tested on hardware.
---
 drivers/iio/accel/sca3300.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/accel/sca3300.c b/drivers/iio/accel/sca3300.c
index 67582cc34..a8dc911e5 100644
--- a/drivers/iio/accel/sca3300.c
+++ b/drivers/iio/accel/sca3300.c
@@ -121,10 +121,11 @@ static const int sca3300_lp_freq_map[] = {0, 0, 0, 1};
 static const int scl3300_lp_freq[] = {40, 70, 10};
 static const int scl3300_lp_freq_map[] = {0, 1, 2};
 
-static const int sca3300_accel_scale[][2] = {{0, 370}, {0, 741}, {0, 185}};
+/* 1 / sensitivity in LSB/g, converted to m/s^2 */
+static const int sca3300_accel_scale[][2] = {{0, 3632}, {0, 7264}, {0, 1816}};
 static const int sca3300_accel_scale_map[] = {0, 1, 2, 2};
 
-static const int scl3300_accel_scale[][2] = {{0, 167}, {0, 333}, {0, 83}};
+static const int scl3300_accel_scale[][2] = {{0, 1634}, {0, 3269}, {0, 817}};
 static const int scl3300_accel_scale_map[] = {0, 1, 2};
 
 static const int scl3300_incli_scale[][2] = {{0, 5495}};
-- 
2.43.0

