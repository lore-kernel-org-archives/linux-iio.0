Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464807;
	b=BI1OEz9ruasxP43Mwm+E1B1Be+X5YScM6VjsWV9NJgbgc3Hju//SLNYR9pmTrXq2r/rp
	 kElLTJr9uf2J7DbF/lTtoeIZWIWvrPN8XdkG12WrjOBLpBl7gytE/EgALeszHmR+xp3zG
	 7WC42Xg2EgIbVgjTIpdgsHa9waVv/rx21Hg6MkLsjZacNrDpNzCcue0k4fYxemC2yPZFm
	 6vTF5nYPZjejksrYgX0xXA0d396v1v1Pr7OOeQI2ATwUA2crAcyz2Dp3sSl4pzVt2wl+6
	 6Ek6Lr1F+kAvI6vcm4oHujHmSifkyhmfWLj82bG2vrf6dmoCWQtdvjROQeu/HeCL4iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3eTpA7z0KgTNd95Da/o4CN/bEFaCEEHkMafjdm133JU=;
	b=fP9Mr9DRONGqKUubEgeaW1IolG1yR6KARBJpAsJ5EC+nB1ORSgqP3Ry8bYqiukHo2oD1
	 H8wqexiHyL89UzdahbnvwV5dNzBWiu4sAJy0R92EJSxOs34WZV2lR7ECaJ34MuxX5zCVk
	 13PObh/wmlWsc7OmUDIGXe9P49nqLhxifIySydhnwIyROUSnqb3HLPTYuikSTPlADt2t7
	 fy0ievk+o5WoI9NSUgXs3h2OdLGpOylwTNnXC6fgRHU+w4cPo/9Sm48uE1EfvUqvlVPgY
	 bj9T347sssNcHb6flxbGp1goDx9Z2DI0bIY0A0jmK1y9YtooiUsGbIhfJ5u3ifE6fGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S2R+NDOn;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41847606A334
	for <linux-iio@vger.kernel.org>; Sat,  5 Dec 2026 10:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41847606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S2R+NDOn
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so2036369c88.1
        for <linux-iio@vger.kernel.org>; Sat, 05 Dec 2026 02:00:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796464806; x=1797069606; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3eTpA7z0KgTNd95Da/o4CN/bEFaCEEHkMafjdm133JU=;
        b=S2R+NDOnZ+CIumakzXlNk5a4ijpRHoax+y4cHyC1DhE6Tg5e5NcyVuIjRK83XEOd1S
         fNYWSEUT0CvgtPjoyH0a31Krlp4jf3sT0C/KABbEyITo35U8fFKSGP7p+mBCdiMRcE+P
         beJMfsfscywFU0DVlpYXhdPfH9IiFvykoSZJsc2gMBFvGAa/dgJmpV3G5I6gxiF/5fMJ
         6GAxK7dQS83BxFPCyscGUXK5Y+GkK5HeeOX17XtlrwMtqs7pMoFRP08jise/KIumG/QP
         AtA/8KhJt8AJQLiVxA9vA9QZr9FNU4OfaRu00G10G9OoGVbE5o77XTJQxW9NK5AVg7gS
         L3Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796464806; x=1797069606;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3eTpA7z0KgTNd95Da/o4CN/bEFaCEEHkMafjdm133JU=;
        b=2BCOnEaUT6rMQmBIXWtYWjUNg8Hk5FO5q6yq7AIuZbweH8Wxt8DaLGF8sadJ9/NXEu
         VfC2PJvOZ8C8MxHi0LuN7INsbywfOwj/g/G6ljL/o25nNmsZY0mZ4zGTVS0mz2maNR8B
         I9DwMKm0tKtr8GVaeF1y2/ZYSaUBeIF/sH4pS6J2kzruTZHKop4pS8nQYTzN38t+P/nA
         dGUYYQ9JKu/MObR1aCzPDWEn2ufeV0E2BD5LQVjuDZ/NCZE1jpS4jM5VdeMQbcGsbev4
         MqOV/gZKr1VeHalR7UnSh1Q4n+Xmq1sxzMTBXep8Cu47+PWHeRFtx0OiZh9gpNvGDrFR
         IlAw==
X-Gm-Message-State: APuU4Z9MAOKqBn1l/gQAwcNJpWmsIrfT5g6RcuEtwaycbbGOm+Ysw27n
	ezWJexqFBah0lfK42gg/B40CpOgPaCAcMz0+WSyXS7R+LxtGtpCwFfUh190aXdmu
X-Gm-Gg: AZFdTZdXK0SSToIeM/0cR3THwAiBoIuKc/lkSz5z/p2zSEacegdl3gXKxV5irub9vWU
	YrRTm2m+bDHCikiO7cVA1rW6DHZo/ndb1hKeSnTaWVp7VOBkiXN4Tbantj2Z/9JJZs529g5WSJM
	SCSQKyFc84uhxvEF2nZQXzZYKm0HhMuowTozyo4CMvhwDorusWtVX24Nfp2K9tINI9XCmk4Bdaz
	/XI3Ou8pWXZC6fGCwMs1v2/lwudhWPbT5SoL2M1bpYnVk7/slpgEGVEQ1c6tbL0QOrCgJuAw9Ar
	UmcobqEj2LdCNUgZ6ahUj5ijWLQ4DDGT2i4XdrFxEHZPxj4tOeDeB6fCVZVD94HJhgkcgBE4Gl4
	mwTT3wWdUNWTOUijdFms/N4aDQ3P+VvY3HO4O5y00xs5Rj8AHGmlxPFewNTodt+bZwZTKQhXu+4
	Pc5aFO/KVBYT0IIUNxEN+zjI2GJjCEpRQJXZab0NYNh3O3Qkm2RkhiBGzxeA1ejxTC0kvhRj8Co
	J82vJho6RIrCFSwlwgwkmLebdMFmfVxenK+StPBYURiJ9MyDCYfa3ngVxQd+n+RLJ1Jerm/3lIM
	XjwI/xIYHOLT4qgx9msgo196lu6IhrJ37nKJEkea
X-Received: by 2002:a05:7023:a4b:10b0:1b5:c8be:5dd8 with SMTP id a92af1059eb24-1b5d7248525mr4248416c88.38.1796464806128;
        Sat, 05 Dec 2026 02:00:06 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm16860064eec.15.2026.12.05.01.59.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 02:00:05 -0800 (PST)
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
Subject: [PATCH v2 3/3] iio: light: cm3232: reject invalid calibscale values
Date: Sat,  5 Dec 2026 09:59:09 +0000
Message-ID: <20261205095909.47225-4-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205095909.47225-1-vineet789thakran@gmail.com>
References: <20261205095909.47225-1-vineet789thakran@gmail.com>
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

Accept only positive integers and return -ERANGE for anything else. No
upper bound is needed: the largest product in cm3232_get_lux(), with the
shortest integration time, a full-scale ALS count and INT_MAX as
calibscale, still fits in a u64.

Fixes: b84894c7f088 ("iio: Added Capella cm3232 ambient light sensor driver.")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 drivers/iio/light/cm3232.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iio/light/cm3232.c b/drivers/iio/light/cm3232.c
index 6f0ec4ce6207..0b07c9522131 100644
--- a/drivers/iio/light/cm3232.c
+++ b/drivers/iio/light/cm3232.c
@@ -270,6 +270,8 @@ static int cm3232_write_raw(struct iio_dev *indio_dev,
 
 	switch (mask) {
 	case IIO_CHAN_INFO_CALIBSCALE:
+		if (val < 0 || val == 0 || val2 > 0)
+			return -ERANGE;
 		chip->calibscale = val;
 		return 0;
 	case IIO_CHAN_INFO_INT_TIME:
-- 
2.43.0

