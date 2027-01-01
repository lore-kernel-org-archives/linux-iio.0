Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798768603;
	b=rQdFszqsxVUDOQnY5Qa3BoYrAD/ur1kkvbier4oSfC4/2O2UPkk0hLGetcbpS81lnHDz
	 KFSB7DDkRBOOJ2/oI8nVmemzOhIe2+g4vE7bmS8mwBmPMCwCkTC7kvJTYHWPpva4VePdH
	 bzHm7LBZDMcc313ETPG+C5GSX7TlEPJ4SODMSoE/Pcl/LBCBYiGcKsUxZ0+iLOPjRVLHe
	 QHvuS7R1aNWBmac0zmHjj9mbXNwTsGieyOGNlNyUX516RYN+dxbGo7vmt3nVVfhq1Ms/N
	 9gouOdDQY/n6vGgTfKIj2ProBl1Z2O7aErxmCbjQwJ31vcPCBLqzUV1h24xS/B9xovA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798768603;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Em0RdR4EFwIf+msdyZaF1KllRpDjrr8nCTwNW1pWDHU=;
	b=fAi1SaaGGJ3pU/VPyJzmfQzRo/zgZUzYzmM3Dtch2Qi26c9nbrRdBWd4qbu99A0/8GPz
	 eYi2ChpvAA6bPWHlHyvQHPactUKyE7+Kxp0KbRJkJ3BswDOq1NyQaYbAg46skb1GfQ8yv
	 uuIpNoS9lREwYfIr0M1YVc+SodUbPuIMSEoaTdJj8vCO5Y3nuoRogw81xvEYaUcpbnBx0
	 RtnXlAef54hgEBYUjEDdDw1APNoK5sLq2PkqBvm7P7KMVs/bOBxZW/AZFis/kOyYwVFoM
	 5xU+gKYCehcMalJm9eDUgVTkT6RlR0yy+UquGLAKJGzQUfqq0VXKxkTjM6rr0fNWZTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QXFIxnb8;
	arc=none smtp.remote-ip=74.125.225.137
Received: from mail-wm2-f9.google.com (mail-wm2-f9.google.com [74.125.225.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 890A0606A31F
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 01:56:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 890A0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QXFIxnb8
Received: by mail-wm2-f9.google.com with SMTP id 5b1f17b1804b1-4bdd39802fbso21571075e9.1
        for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 17:56:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798768602; x=1799373402; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Em0RdR4EFwIf+msdyZaF1KllRpDjrr8nCTwNW1pWDHU=;
        b=QXFIxnb8NQPmEjKx3XXEI4LR1fncXq+6RwJaZnFbWTNTsqnxoU4oVFC2PNJ1fpvz5P
         5FWSOgYnYahcIJF1oUxIwnrOwAeC/HbSdSffJDHixAWQQnhSgQjqXnYjley6hFW0lI6h
         +tBGnWU3NHBSoSsQhPRC9gHU6/E/c+Xq5PYVJliTRlNkSnHSiZqbT5Ou/BQ9995EnMUI
         33d5Ht0TjiqIE4lO/kgYWetKdwdUKLtEDr32lP1aUgZhgrK2OcFYrWnwDGYWUQQ79c8C
         HUFNQFm4SktAUAjyAz/S/ugMXNhti8gnolkn+514+v/yycOwy0wdGmWpOj8SFeqCP78E
         DjUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798768602; x=1799373402;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Em0RdR4EFwIf+msdyZaF1KllRpDjrr8nCTwNW1pWDHU=;
        b=Hwb2M70ASHh2eKEfSVqFKLl5JuK2SuHQAHcoiecz/yOt+IRscm+4NtOYqSRnb1sLWv
         5x8I94S9iBGOlx6/u5gi7HoVHgJ/3fLv5zOb+Yf0iVqvgkp/cfMknvfcsJKaM/6vChvj
         npSZzx4DMR++trR0PoFFmO9IwTVTE9P/EPVSOVy5sp2LRZDpzyn7QXHeO1v2P3/ztvZw
         pNyANdWkRvh99BOur5XpwSZoT1E5wp678gtn8mqkm2QzJJ+yz3F/QKw8vQVj7+MkShEn
         W0p5Fml9D3qHCoG7akhYYff8SLJ7iOiIIrIWyH2YUI3pSyiccQeoS0IzlBYvV1pxjLpw
         K4/Q==
X-Forwarded-Encrypted: i=1; AL+hErEunoJ7izSXErThq4Un4kG5QwmkRe1oD6r/ouXOnE9GWOAV7CYaJ97SokLoBgWHcUj4yZQ8TBJ53Bg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzVxnENuj/ROhoRh095m88U0wCp5udI5NNlqQwwLlLgdm/YA0L
	8Dk5AEQpKP3RWYl1jvoR6OXHM5bGZTuYBer3ZbubAaTuinnPSpyUeFEX
X-Gm-Gg: AZFdTZe+OfdUdKUeJCPLAPZj7P2YPgD805xiW2RBH6GWOka/KUm/UVkGVF+nQHMPHfW
	73y1R2f088WgJl1AKMvks03Qv0OqNp1zP6RPx0Xmu0msq+Z5gpT/V4jHuYaeyIl+eZqtAE0PlDv
	ahCrnNCgyWxi52hbxjFDbu3a0/Wxb7XiiX7lKODyZhqUtKMYgSjwvehzDTkIBWvUV2i6bCJ7QLm
	poB4IYnIVxpAXASBZVOXMSjptpcWIr67/m1lO3FKxDZ498+ulqUMNOHJNIc7mCIQtB0sWGTMBKx
	qbNjNSgB3SJ/gwzw5KXqidoKQZVpyXKtRn5zcdq0TpVj87YziP7+hycAm7gS7j9vmVW78JTVe+V
	wBnHFXO8goGboX/40bSBtSSI9MHM/oQMD6e/gzgLL7ykfynHViyXm7/RXa/uZMpx8O9l63yRAJB
	E/Bks5mow1dteNKMeE4iYEc6TuJ15ZGjKYEJfUnZ5+MenN8rFeRwnPy6mQErlr0BPWl1WNKMXjJ
	+xd9+TOKhGy2exfmITeyE9dYwfHeKzTT7Wf5tVLU2zaZnu7TpvBbc5BqG+TLfkd74MlDBI+UBNX
	ab+xrhzwZ595bJh+7f7DEFbRop69Vfuk90q/v7f7Bc4Fv9LKrI/IUZ8HaEa/IWeReLFA+A==
X-Received: by 2002:a05:600c:4ecd:b0:4bd:bb06:c608 with SMTP id 5b1f17b1804b1-4bdcf8b8dfemr510774255e9.27.1798768601823;
        Thu, 31 Dec 2026 17:56:41 -0800 (PST)
Received: from bayram ([151.250.255.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm1005195435e9.6.2026.12.31.17.56.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 17:56:41 -0800 (PST)
From: =?UTF-8?q?Bayram=20G=C3=B6k?= <bayramgokdev@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rui Miguel Silva <rmfrfs@gmail.com>,
	Carlos Song <carlos.song@nxp.com>,
	Jianping Shen <Jianping.Shen@de.bosch.com>,
	linux-iio@vger.kernel.org
Subject: [PATCH v2 1/6] iio: gyro: fxas21002c: Fix selection of the full-scale range
Date: Fri,  1 Jan 2027 04:56:27 +0300
Message-ID: <20270101015632.1437-2-bayramgokdev@gmail.com>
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

fxas21002c_range_value_from_fs() returns the index in the range table as
the value of CTRL_REG0[FS]. The first entry of that table, 4000 dps, is
only reachable with CTRL_REG3[FS_DOUBLE] set, so with FS_DOUBLE cleared
the field value is one less than the index.

fxas21002c_range_fs_from_value(), which does the opposite conversion on
the read path, adds one to the field value when FS_DOUBLE is cleared.
fxas21002c_range_value_from_fs() lacks the matching subtraction.

As a result, asking for 2000, 1000 or 500 dps selects 1000, 500 or
250 dps. Asking for 250 dps writes 4 to a two bit field, which selects
2000 dps.

Return the index minus one when FS_DOUBLE is not used.

The field values are listed in table 35 (CTRL_REG0[FS]) and table 54
(effect of FS_DOUBLE) of the FXAS21002C data sheet, rev. 2.1.

Fixes: a0701b6263ae ("iio: gyro: add core driver for fxas21002c")
Link: https://www.nxp.com/docs/en/data-sheet/FXAS21002.pdf
Signed-off-by: Bayram Gök <bayramgokdev@gmail.com>
---
Changes in v2:
- Name fxas21002c_range_fs_from_value() in the commit message
- Add the data sheet reference
- Move the comment in the code next to the FS_DOUBLE check
- Move the notes on tools and testing out of the commit message

Testing: both conversion functions were run in a small user space
program for all five ranges. Build tested. Not tested on hardware.
---
 drivers/iio/gyro/fxas21002c_core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/gyro/fxas21002c_core.c b/drivers/iio/gyro/fxas21002c_core.c
index c2feac450..f60008b75 100644
--- a/drivers/iio/gyro/fxas21002c_core.c
+++ b/drivers/iio/gyro/fxas21002c_core.c
@@ -271,6 +271,7 @@ static int fxas21002c_range_value_from_fs(struct fxas21002c_data *data,
 	if (!found)
 		return -EINVAL;
 
+	/* The first entry of the table is only reachable with FS_DOUBLE set */
 	if (range > FXAS21002C_RANGE_LIMIT_DOUBLE)
 		fs_double = 1;
 
@@ -278,7 +279,7 @@ static int fxas21002c_range_value_from_fs(struct fxas21002c_data *data,
 	if (ret < 0)
 		return ret;
 
-	return i;
+	return fs_double ? i : i - 1;
 }
 
 static int fxas21002c_mode_get(struct fxas21002c_data *data)
-- 
2.43.0

