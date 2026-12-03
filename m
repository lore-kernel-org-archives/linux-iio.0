Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319210;
	b=a/IgVzgpaoLOEKCpSGSkJclUAn5aIfxndw27ETGatYgJqh///xG1M20gi4EHp5lb/ZQl
	 YzbcAJ3z9aAHRch1oJXp4xPF6knk+RfhDE91ra2Cfxhmd9OxATsRkVT9g1kxJkxvcApGE
	 W6Wccgub/2Unwzls/KQr3nNkFhCBLznvrr/3lMhGBmwy3R2AxIKGfUoYMxmAl+D2tC8cq
	 sjh37njvJIN5Ts3GAUKA0g5fZKK4AgvDzlrQIFQ4KOoY5ZHkv4I9SvYz4A1BLHL4oO1fg
	 l7eSmKXkKDX/DvMmNQkmmB480jfwI9Eqne2toLbCeLop7Ws7yPRCOLh90hXIuFWPnZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=e10Z48WF9KtvvbzwEP/96ZpzF1ZC1E7izlS/X2LPvKI=;
	b=Ln+Z5mVaGETwpc/NT1D/1HcfbJW6ngq+WRELwR8ibHylX3VoV9ROcX1XHHpf6ltZuTCd
	 Vo/I75eJXgDeGglEfzoe/1cSMuJ8/3dJIfk6T49QJkZ0u5bSx2dAW5f9u7D58I1M+ds9M
	 FAWI58u/ZFEQ3Ya8muR29lo911xogRdITBUBXubN2wXMIaDoNDjH3ORlHuQBAaP3lfFG0
	 HYm3bSeuwtL34njOfr+5D+lkS+2IEfPyaTbAySItV8JE1jLZ7sYYraS1Jm/DuQ84LXXxE
	 RP/r8f2MacbUzuYUyNA0LreBeTcELZ8P4JETiSQ/Fn+72Os3IOxtt4KUx3EL8gnF4bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qLG137DS;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5994F606A680
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 17:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5994F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qLG137DS
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-49d05d51553so50335e9.2
        for <linux-iio@vger.kernel.org>; Thu, 03 Dec 2026 09:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319209; x=1796924009; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e10Z48WF9KtvvbzwEP/96ZpzF1ZC1E7izlS/X2LPvKI=;
        b=qLG137DSfTq0JCqQpHyryb5zqpthYHyWPrsEFUYf5mCC2FZer5IJ7dc1l0Rw15LzaL
         vR8VRwVWNxipPrzHMFqwrsCubM8C5S7sYXXf2KY0I4RvZkFkTsJc4gJSbCsY7D+kqLzU
         WnKp1sxYw/iyPu+g+WKCAswP0a1w5wlRYX0j7x02UgCXk/QkwuUfnYpZnF4T6yniDdQC
         2Ff0Ct1VnyhXFX4Ozf9mVM9IvPx/uGdvMV3QDv3SIFwwlgBqBO7srACTNfxLq60sJyUQ
         HY/7vZfn6qbFBAFJ8Cra6tZBGtEMzX+Y1ZVvF0Of/vn4KksBxQ9oDPR9xq1ByM6sVivU
         bshg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319209; x=1796924009;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e10Z48WF9KtvvbzwEP/96ZpzF1ZC1E7izlS/X2LPvKI=;
        b=BNVwSGtgQNi2QVvWb+oJn94Gq+xvNDCHfT05uQUJcLK5BuPVxdxwp8UIOHxiLXXBxv
         Ba0JYAGlABDTda2rxpJ0++4Ph4epnfSCv90cEGadIfHuAKnyf9QZJiJ8o2CgSg3jSBG6
         JM4OgVgu6flb6nqcaQY+ryIAJSSNwcy0Pl7wzEVRtE9A/SO3KvT4JLgxPhc5AyrCbbiu
         69KMWG8WUB2L+BVfR5WKYhmO77em5SvKVmAiOCOlvTHE3f0k4rZEimiWyszL70lcB8eL
         E8/FjJMPMAovJTQT7RBe/Y2zKZQdAH3OmRWS1THzugKygpUrTsKgyQKKzYRMhm3Zvwz8
         bRHQ==
X-Gm-Message-State: APuU4Z8EGA/zIs0WoLXZlg3aLGfcYuVJHZWHM7/lnqD9/9ZysldNnFFH
	hcXdJTste756C9bQoaD6qwAIkEt3YsDYOD6DsvtQdEX8+cHTKu0Csgn2
X-Gm-Gg: AZFdTZcIfr5EJbWQayyQJpxLPgV34kCsd4H67fI2ak7QAlV3geatX1zJF9G3nk5tHB1
	LMY0FA4ufPcteK18K52ilStpIwYGjMfePjgJlTR7zFUNz5OHc0CX1IwTXe9Dm1W5sZ9CYJx1xFD
	T3hhxFABOwC2djrl18YP7G6jpMwrZ5bi2B8HMAQqlAW/L5zqnhxpJI40sOdVDo4Ym732qvn4u2C
	zY6r8pp6QpMs+tzjfAXBAn77K92rL5G/1TH8/Y2Z6hBQDCN2L4B3eIgoKNILfdXyNAqf5vFJcui
	Vjx25HKeeSPeM3jnWjoYLoRDVlGi+vXg/b0ol0mUbLutAwUojokNq0WTm5vYsq6rwZGBct7yZmk
	Y3mTRCGgBLIfKSt3qUSwdgQ9n9fJhHAUhfodJpRaoHSy0jsIpscRsYIIxiFIVw6q2y1rfLgsgNE
	IA9iLbMAIDKMqRcmy2Dy2Mil2qqJ32r4hLOuOJZUKXyQZF6NCWJIa3W/EG5+oKUUOobyYo3v5Np
	y1qi6a0FpYtzJFnSfWr8/WWfn9ECGeQuafE3WtUi5a/2PCoxZctvH6AkkBrRu6pkOcEMvZGc/dJ
	+4qQvxqft1z0Y359DIYI0JInke7Ud2QQvdGaLKazwHXHLMdAq3t6/HDLVD+0pxDZLav6lGwJ/A=
	=
X-Received: by 2002:a05:600c:3b91:b0:4bb:7e4e:de53 with SMTP id 5b1f17b1804b1-4bb8881059bmr1041516295e9.12.1796319208829;
        Thu, 03 Dec 2026 09:33:28 -0800 (PST)
Received: from [192.168.100.235] ([154.182.95.194])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0066657sm74447655e9.11.2026.12.03.09.33.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:33:28 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Thu, 03 Dec 2026 19:30:05 +0200
Subject: [PATCH v6 1/8] iio: adc: at91_adc: skip unpopulated triggers on
 teardown
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-at91-adc-v6-v6-1-bfa754299f54@gmail.com>
References: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
In-Reply-To: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Maxime Ripard <mripard@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 u.kleine-koenig@baylibre.com
Cc: linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Abdelnasser Hussein <abdelnasserhussein11@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796319202; l=1574;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=BS0VtuiFpj1Uwdgp+X3wlICtTcH2yRDZh9XZislx2/w=;
 b=bfnvOOlfluHW7A05d0sU1MKI+oMaa7K/2LxTaaSCyEcTo3U0a7hr3pqOA985lWzytfAMt/rEM
 QOosYT9mSZcAuFF+qgL236++2trk4LphzJYhW/BoHCHyGXTP5BSiAR7
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=

at91_adc_trigger_init() and at91_adc_trigger_remove() iterate over all
st->trig entries.  External trigger slots remain NULL when
"atmel,adc-use-external-triggers" is absent, so skip them in both
teardown loops.

Keep this as a minimal stable-backportable fix; the devm conversion later
in the series removes this teardown code.

Fixes: 0e589d5fb317 ("ARM: AT91: IIO: Add AT91 ADC driver.")
Cc: stable@vger.kernel.org
Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index 0ac74ad92fca..a4b1d08e8081 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -660,6 +660,13 @@ static int at91_adc_trigger_init(struct iio_dev *idev)
 
 error_trigger:
 	for (i--; i >= 0; i--) {
+		/*
+		 * iio_trigger_unregister() is intentionally not NULL-aware so
+		 * unregistering an unallocated trigger fails loudly.
+		 */
+		if (!st->trig[i])
+			continue;
+
 		iio_trigger_unregister(st->trig[i]);
 		iio_trigger_free(st->trig[i]);
 	}
@@ -673,6 +680,13 @@ static void at91_adc_trigger_remove(struct iio_dev *idev)
 	int i;
 
 	for (i = 0; i < st->caps->trigger_number; i++) {
+		/*
+		 * iio_trigger_unregister() is intentionally not NULL-aware so
+		 * unregistering an unallocated trigger fails loudly.
+		 */
+		if (!st->trig[i])
+			continue;
+
 		iio_trigger_unregister(st->trig[i]);
 		iio_trigger_free(st->trig[i]);
 	}

-- 
2.56.0

