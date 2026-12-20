Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769366;
	b=TphoROW5cyIMvfm83TYg2T1zswO0uhn50yDOsVAcw/EfX5MUIi7x3Mig5nvqNb8cDnIe
	 hD6HK7X2vMGLhr4wt+DF+l6iUthiuRksjCKGDWV03rTuDoH8iPFmbAPgBddIYJQM0K5mm
	 xrksygCBU4O8Uy63P+vtOCv7MUWel2GaUo8cafW+JNEGMtazHugN9HMX/vD8SNOEVWsxK
	 Svxy33+Lsx6KPgyGjKkTUmnxXZjWqwK7BCtQPam5M4VVCAmszhVASX+oPSXLyh95pFmKy
	 LNOMU7W4xdA2fPmipaF63NqKw1Y7UX1SivW9Aus5+YAX9+t72k7VgEL+uD93LbTigLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Cptf74hsCzLX7E8NJI9HFE9iCR60oTm1IPy4QUg4yr0=;
	b=J0ZYuu+3IU0VmIeJ4eLwU5XeJ0rHtI6GxI6W3HZB0pvdKKN4NFtRDKAGTExJ2Vf36QU8
	 gXySewksn22ZTShzA5ONMAxlYd9GZPa/JH+9h9w6yBWFae+dpS9dTPGExjFr4/Ilq8Xc3
	 sQ7TAY6fJpOqfSz6HPg2Un/ikDvx0dnYHVA3jSdQpzX+EScBonYAaD492CFXi9dMNt6MN
	 ob6RGJnNHSu6xttFRGzkQzcZETw09gVRUZf5iaoauxFakzm1+AuMT6GzKrbcDfryrVORW
	 WPCo8XjxcilbhkCFBW5l6oiqDRoGYw1n64r45wH8lVlF76nhK01PIz1LrrYQNcl/mGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aM2R9okW;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8671A606A325
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 12:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8671A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aM2R9okW
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so14005485e9.1
        for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 04:22:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797769365; x=1798374165; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cptf74hsCzLX7E8NJI9HFE9iCR60oTm1IPy4QUg4yr0=;
        b=aM2R9okWgQVvAK6qPQJqXqIwDr99gLlDakDf5qjN+UVvZTOP/c7jMMhDoa9qj+8iQk
         1MrvAR28z+5F3eGSZ5GJmMeajqYhtByTknp9bN/n9u35On7MkCat8IibkqTOtwKsEnzN
         NxuR96UsvIBjS06luOKV5p0At/CmDJMR9e6agzFIwNg+L75qJymkIq68J4aMOSXZioY0
         5udLzguk0yPmj7bLg14x2cn0OMkmK72cJ9lJVG88CWvbnwP8EA3Bm65Rwp58u0Tonaqq
         OqrlY7yI046Ob5LNweWFDqqhR+w297Gklj8PFGvlRvgkN4P5fQk1vfCh6L/P8nm92EXR
         k42w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769365; x=1798374165;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cptf74hsCzLX7E8NJI9HFE9iCR60oTm1IPy4QUg4yr0=;
        b=PeSq3dGNVD+1iKFLt9P47pS02Si7WUvF9fxuXrwODXBy++B1SmP660wwY0ozi12ftw
         fC37+Hc7yH93DQT7idT3ppaque/XB7QCGCwhxg389/Sr0tbJE8bI4dxRgtZhcw4Qpd0w
         J5HQ6uv7Sb0SeEU5DV9Skf29NfMBSPCP+4BxeOKKqvaA90drHm4N/poK5A5B/74H/125
         pIVla8IISoUMFkJvn8lAEjbiqHDrSnHj9/wQo64ZHXoKsCDCNfJmiCOfRHaBEMINHZRK
         jWa72WJl6vxpbTkGBgOaNRq6Vm98YARnhnob55QGH3RRBWNjaoukHR19PFxCoubbb0ah
         uwmQ==
X-Gm-Message-State: AB4q+uFuWWsk9s2ioVd9qc0eF64JDyUqjxUH53PsOaIf+Czw5qyEA6wc
	U0r2jeLitKlTnfUhqt9FvbKUZ7VYtaOAppBzjV3KivpahZ3Q0qBjFdMo2Zu1RHBq
X-Gm-Gg: AZFdTZfScZszQUCnkWzUq91WNgv2lEXmO66XLWGdqGGyxLJ8SqbQpFkmFnyrjjXCt9w
	z1i0C8HNm9aPhu2P+uNOYuekFpUDti2GzQCVhNyFtQYNHYUljXLucWL5OC/RnM2kh54cXhCl/fr
	jwuE8Nsw7+JLwwSBE4BdinsZMF5AFVDFcJVE+3bq/sECLpSmQo/bun/GxH8yF11CWb2/Ng0zaTk
	DV7MLNyVgt3aQsCZp4s1IZU/pAvcFH32stkh1dJF3pcD1JC4V+KwkJqW0ESRQTjSSE6joMpbBvI
	350MWZ2dK/gkqR99HgiFLfC66YUgoBJVxudnvHx7rl59OoUth/j1UMVKHkiyQ5BhBzdOmRohelp
	xw/wcWaRLUq1RB1GIIFxaPQjfU1Wr1SywPin2Bi6XIgfaNkARxDHW6wf3kFhwiC00C7sNKyfDC4
	rK189KEOBdP3O35U5FS/GLKxbfWtHFQAliH+C2kyD6nQxtsWPblhQpe3bDS0rQ++o8DvmNWt3O/
	H0BmnvSqt/byw29HWfGMcylpEj+axWf5ZQ6LKlMoKbH71CQToIefeyDckAy7vHptmuIVpI31FFE
	VT4uEgzuA9wYdC4C2MLMcZQBXydWNE40oybrcp+qHzWBRdhvRNDO5y6Su8rXnyQgZHfZmuqCMYy
	uCOwZWBtMM7KZrdQP6Yg=
X-Received: by 2002:a05:600c:692:b0:4bc:38fc:8140 with SMTP id 5b1f17b1804b1-4bdaddce8fcmr77675975e9.2.1797769364803;
        Sun, 20 Dec 2026 04:22:44 -0800 (PST)
Received: from [192.168.100.235] ([154.182.98.151])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0354sm9900479f8f.41.2026.12.20.04.22.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:22:44 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Sun, 20 Dec 2026 14:21:15 +0200
Subject: [PATCH v7 01/10] iio: adc: at91_adc: skip unpopulated triggers on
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
Message-Id: <20261220-at91-adc-v7-v7-1-9ef936d4e3d9@gmail.com>
References: <20261220-at91-adc-v7-v7-0-9ef936d4e3d9@gmail.com>
In-Reply-To: <20261220-at91-adc-v7-v7-0-9ef936d4e3d9@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Maxime Ripard <mripard@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 stable@vger.kernel.org, Joshua Crofts <crofts@kernel.org>, 
 Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797769358; l=1561;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=Nb81AOL7NSJXv6lqp1t0+o2TkpGCdYcJeZI+PP4db/w=;
 b=x9qF2RTVNxDOWvmWjNGFY69cCNSgg88EsJz3yErgtCUXL4Q6yk/Km9giv6KWeFpQAQBRRUHa9
 oenrlan1dd4CqVB1m8hrIhaoQcMgqd6JpWZV32ddeNpC4PO/kTOzcbr
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=

The driver keeps an array of triggers and leaves the slots for external
triggers unpopulated (NULL) when the "atmel,adc-use-external-triggers"
property is not set. Both the error rollback path in
at91_adc_trigger_init() and at91_adc_trigger_remove() walk the whole
array and call iio_trigger_unregister() and iio_trigger_free() on every
entry, including the empty ones, which dereferences NULL.

Skip unpopulated trigger slots in both loops.

Make a minimal fix to simplify backporting. Moving over to device managed
cleanup will shortly remove this code.

Fixes: 0e589d5fb317 ("ARM: AT91: IIO: Add AT91 ADC driver.")
Cc: stable@vger.kernel.org
Reviewed-by: Joshua Crofts <crofts@kernel.org>
Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index 59d6ee25c30e..ad9b1c4796ba 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -661,6 +661,9 @@ static int at91_adc_trigger_init(struct iio_dev *idev)
 
 error_trigger:
 	for (i--; i >= 0; i--) {
+		if (!st->trig[i])
+			continue;
+
 		iio_trigger_unregister(st->trig[i]);
 		iio_trigger_free(st->trig[i]);
 	}
@@ -674,6 +677,9 @@ static void at91_adc_trigger_remove(struct iio_dev *idev)
 	int i;
 
 	for (i = 0; i < st->caps->trigger_number; i++) {
+		if (!st->trig[i])
+			continue;
+
 		iio_trigger_unregister(st->trig[i]);
 		iio_trigger_free(st->trig[i]);
 	}

-- 
2.56.1

