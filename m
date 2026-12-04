Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401725;
	b=LFXRne4Gv42wgv0CLMZFygyrEWPQWZsQzUCnn1/V38qFE7iNQIOXxr/i+pAjsKvJPkC3
	 sXc3SEGp6NK28pZ1/CBin6bQT7KE8f1s3k1fP/m/8vEII+b2GrWrFvUapE5kDR8NNyDqV
	 xqOWtOhvn2hgGop1jKSQIIwOIZfVroT5WL45SrVfUB5XJQ6AODfJAYuJNp9xCEVavY7+y
	 +qMfAPtGwpzZnhpPReXF7N0z2Ce7lPonxjpZqk96Oc3HmPn3y5dCCNs5vM4N07p2Ve9kh
	 YyN8W61g5KyIcBJD20C/6MM0uWDzAdc1oipMs8oFNhVtQyOTs865icq8eCads8JOGfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7yZzFO1suMwCRZSDcBGn2tA2uLoRRvDWMvd3TZ3UwxA=;
	b=Gm/buw6rSdwHqr2HbWWJUL9ACgYR4PzwW0cm0N4eApVImWUqzeNLovcueeW147sh1mqR
	 LTYAY5JuXxfyV+QgoMgBWvPpnPGO+qNc1/Rzg4ZW5WRxdMcQ8ZzN9VlBiPlu+IrD3fkKA
	 ZV0mQ9PENojZz5LLyWkitCtjHUwq93cIm4EyQ0fKUleDjW0EbqNyDKtHUi9PDl3nk7q0C
	 ybFOKd+kk/3Zj+HwTRHMcTnOLoNHYKMJ4WOzFNC0OKZWyOR1ZRCEvaeVKyKnazu1dsdUL
	 B2Y1GW5niHSeNP4EDShmASj+rCjb2uC47SAOUZ6O5Bd6+mSd8nh9rX//t+BZP0+21kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Wndws/IA";
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC681606A680
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 16:28:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC681606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wndws/IA
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5cd9b3131so559708c88.1
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 08:28:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796401724; x=1797006524; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7yZzFO1suMwCRZSDcBGn2tA2uLoRRvDWMvd3TZ3UwxA=;
        b=Wndws/IANPrk0FZ4iHBdUmQRk6IagQTO94bAbAzJLvwG8zGZD91VIKP7nvaJnBZUEZ
         CiUx9BR5XH7PpLYlrnwcdL3LLVRko2ztZHKREI2ZBPLRVnGlyS7pj1Rw0t05MHAYUgq2
         wN4c1IyXrS1GbDdTyGHVoFrjYPjvE6CNRTDduSgfEk9/92jYflXWwQMNWu8nTccdfebm
         q/Vu3OzHkff4aRd1fayXt+x28BEuaAtwy3qYcvQicUTbNFP58vC1cwN4JNK/CW+1XzRj
         oLBnUmpv7WOAtKdlFzJKx0r76il4gBkhXsVWwPCmcH4BwLM/rR8RW5mR2uai5SpMH1BL
         guZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401724; x=1797006524;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7yZzFO1suMwCRZSDcBGn2tA2uLoRRvDWMvd3TZ3UwxA=;
        b=MTneQwpW2bCg6g2YkJiTRlBXLZxsu1M3mrnFHkz+WpOqBaPunOwepRMc3Sm8uykPop
         +x5IBqqXsR88EtMiN2Tq6fUgQdc3C+Auq1fyJo7ZyefZ/xJk9YenROQpoTQatClzyVjj
         fc3nVS1CXHyHZK+ysaVw6Bm0lGfkpBb1hUZ8XYWxHYJRV9HJq7O3HMQZ8Pjonkaqa0at
         J9l/TB8vKPnXNOHIMz0/khtIa65Q4sn62dKbUuNaaqcmprOoGAKA9cRH9qGBa763VDE7
         QgtN3TUfw5nGDAWyy1LZIEzYgd7bpizKreCbS6EK0/ZeZf9BysvGKn93QmLucyt+Ctxz
         nGEw==
X-Forwarded-Encrypted: i=1; AL+hErGBFJfjw1LGDdiGIB58evEPspWqDu6Cwzyw0rNoG3C7bY2RUSJCjmSy/Psj0Oc2HRS/2WpL2MtJwq8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzCucvkICmraJdDG8m4ihdt175oJwr6PhDiNLjjotyPLLoNR0n
	DCKtLL9bY8Y1C025UTVZ2MCqTKnId65hTqE3CmhDKCC8Fjdxfg1rFdbO
X-Gm-Gg: AZFdTZcWhkdoyju9PV5RQNR9ckYnLtkP6M7PEZ8zmZGYOhaEdZQAJ1bCuT4C/syF4lT
	VnuLBdS1D75uQJUNH78yjTWv1b6ogioGkNVQK5C+QE2cAPvJRpjlKxPpLnJTODdj571q3d8aEdm
	iHjl/mnIEmBYRmtGN/RkQv0vTrTw2Al0+TJMtJjQIHWl90GrPfd2VIcMqqkzGXVQwUHBl7vOp38
	HgZhWIbC8AHi+UzFAJN7+3Tqyj07cL8FdmZAdvyS7E69ZyOemCYet9RVeovGAh/BVpeyWP+BWOV
	l7LkndW0UhrC/iMcxiqTtchCA5FLZhj2QGNcraGsxngjXnG9HlXIZPheI4gpH8r6dKTE1AglfAN
	XqS6hAF30XakIQGSdJgqwsgZaH3AZdPxzA/iUDsl2b/OS6XJMFFAu5rZuLTaDJ3Lnq/qA2uH6ls
	qCeStV2usuYhhzBZcrDVws7Ou3G1blU86Ueae+l/80TDw9YdMyJfCXsrWSdIPlwpW0dJH5LGOst
	sp+e7gF0AZsfrF6wDk7/vgkTMe9xv/HV2VNsq5q3LDpEacdn4MB3YzSFuMzhG877bzTs23PxoF9
	+osbGeJ5k6GwE6IBAHa2YmCszMPE06aScNhfsbZ/Wulmj8nuWx3AXBlJoYWInnRnFhZnR3pCOuY
	+dHNcVUbWMQlFR2nU4WqcskPEDA7GHgVOJEFWN9fn7hbccHI1ohItzF1qq4PVxk/tKMaY0Iv2w6
	bfcvecwh8IXwieTy0sQ+sR366sfLioF1jCxTaQdp82vA==
X-Received: by 2002:a05:693c:65d2:b0:386:a416:6c91 with SMTP id 5a478bee46e88-38742db4726mr5344430eec.20.1796401723789;
        Fri, 04 Dec 2026 08:28:43 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm9815193eec.8.2026.12.04.08.28.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:28:43 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Yasin Lee <yasin.lee.x@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH v3 5/6] iio: proximity: hx9023s: reject out-of-range debounce values
Date: Fri,  4 Dec 2026 21:58:02 +0530
Message-ID: <20261204162808.923774-6-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204162808.923774-1-kapoorarnav43@gmail.com>
References: <20261204162808.923774-1-kapoorarnav43@gmail.com>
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

The near and far debounce counts are 4-bit fields.
hx9023s_write_far_debounce() and hx9023s_write_near_debounce() pass the
value through FIELD_GET(), which only masks it here because the field
starts at bit 0, so an out-of-range value is silently written as a
different one: 16 becomes 0 (no debounce) and -1 becomes 15.

Return -EINVAL for values outside 0..15, and use FIELD_PREP(), which is
the right helper for building a register value.

Fixes: 60df548277b7 ("iio: proximity: Add driver support for TYHX's HX9023S capacitive proximity sensor")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/hx9023s.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/proximity/hx9023s.c b/drivers/iio/proximity/hx9023s.c
index b534d3c9f10b..e10463359522 100644
--- a/drivers/iio/proximity/hx9023s.c
+++ b/drivers/iio/proximity/hx9023s.c
@@ -360,18 +360,24 @@ static int hx9023s_ch_cfg(struct hx9023s_data *data)
 
 static int hx9023s_write_far_debounce(struct hx9023s_data *data, int val)
 {
+	if (val < 0 || val > FIELD_MAX(HX9023S_PROX_DEBOUNCE_MASK))
+		return -EINVAL;
+
 	guard(mutex)(&data->mutex);
 	return regmap_update_bits(data->regmap, HX9023S_PROX_INT_LOW_CFG,
 				HX9023S_PROX_DEBOUNCE_MASK,
-				FIELD_GET(HX9023S_PROX_DEBOUNCE_MASK, val));
+				FIELD_PREP(HX9023S_PROX_DEBOUNCE_MASK, val));
 }
 
 static int hx9023s_write_near_debounce(struct hx9023s_data *data, int val)
 {
+	if (val < 0 || val > FIELD_MAX(HX9023S_PROX_DEBOUNCE_MASK))
+		return -EINVAL;
+
 	guard(mutex)(&data->mutex);
 	return regmap_update_bits(data->regmap, HX9023S_PROX_INT_HIGH_CFG,
 				HX9023S_PROX_DEBOUNCE_MASK,
-				FIELD_GET(HX9023S_PROX_DEBOUNCE_MASK, val));
+				FIELD_PREP(HX9023S_PROX_DEBOUNCE_MASK, val));
 }
 
 static int hx9023s_read_far_debounce(struct hx9023s_data *data, int *val)
-- 
2.53.0

