Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401710;
	b=oX/6LkHdqrsO8bgJ/vCO8KTOS0pRP1oRWIB/8wbkLKePS9x+qtE1ELa5Oocui8jEp1ga
	 FQ0vhSbr7S6a0jqihRliTqrryZqtVuHEWmFaPYAMOvO84G6jgLJF1wT8K7Mi9oeVZo3SW
	 X+j7MHt2SdnH9cd7Q1usVF1/HLoI2Jr0yYAQ7ffVRf4PWVgQd5NpjgJ2frxb/8v9TXRe8
	 PogMl3xdAHPfP5E27VRDLIyvz1Bil+TQ7ZVdrjMC8oQg+TXQmFQ8GHtnPRn5imgBQMd8s
	 h95arawIcGnuYNooGLw2VMhRJUxfizQ3Zq4jKZEhw6XRbxp8zrdVv+hglQgN+NieKiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4z6uWqce1B/HNX6mSopCnI3FjHBBODysx6olXWL4Zd0=;
	b=v9c05BU17DZbvK4DQ8h8GO3+bTpdClwcEIiVbLMZKPGud5lsfFbdQRM6pTFGSMZclkce
	 31miRcz3C3wOnIIC/9mhMjVcWoraYURA6ah0D6TQPJITfcF0ziOqZgEpvRUXyknYgc/e0
	 K2Uvac+UCNFo4+EiKe6GQV+K/gU4+dVlmkoKWS6Hjrtd7xeNQCf7DKxAwtJnw7wO1nGCt
	 hXi2S/WjIPdh2tHhK4Z/aLVTls/C0UYlHm28suXJQEuUfgJ7e/6n5RLz/4oRohEGP6Zr/
	 byhdsTm4FqlX/hkRob4mHYJc8snCgH2SQrjc1aSccLEl2Qbu1DydDMr09IeuVgnzUBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VNgjIj3i;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B71A606A32F
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 16:28:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B71A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VNgjIj3i
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-387486ad5abso1657976eec.0
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 08:28:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796401708; x=1797006508; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4z6uWqce1B/HNX6mSopCnI3FjHBBODysx6olXWL4Zd0=;
        b=VNgjIj3i6oqkmJLIM2XrPzcEIHPttdTR/n6llCVO2h7aUcQey7xfSdDAXwbTj3Srr7
         ExZ80B+0VdVlvuLN5WCQd7dqz3ULwmRBfa41T4ztmKPeXcm3wpn0Me7ZzFHX3TssFTOU
         H4GzxnwPGtmSlD8076IwflOLtX60bwTbFAK2qaXhf7vq4hy7esnoFLopqbgJvr6IDcrF
         kuUZnXdy9NdIamtCS52KwAVT6yQsNRJh2LQSZh/J5rOqVHbCxkPyNwswCDVFTMdxU/Uz
         JxeRWfYcClUsfuIQO15jL8YZjiVBuJf+jviKoxqN7FB7frCd9oDOnOAvYoD+A74QAzok
         vw7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401708; x=1797006508;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4z6uWqce1B/HNX6mSopCnI3FjHBBODysx6olXWL4Zd0=;
        b=HATWVyAlwjZj7diA9Se8kDS6FFlRp/PQALYJxZJkvNrWRZujhOjrkb0CT3+i56Y0RS
         HEdWfqblaWsePJPWRlaV4ObN0nRHNOYf6T0IAMae1Vj60j3qPqkdUX8WUFIwzRF5NmSt
         mKiUHyW58v4xD7sLGnixWA0VCiGL7qAyNiftkKf7RWg7n6OoqX003mU7aMfEaAL+cxrS
         w/5ohVNO+KjvXeXRLX/tYiwVkY/c7AWPcgMxa4ELaXke/6iN/qKev69lONvavUtkZwZV
         MSIWV4R7+EWAjiIt6sBkOqS6DpfDDJkhqFOYRUPmEFRyvh6l+a5IrR7ze8VzzCJqO3uF
         lnIw==
X-Forwarded-Encrypted: i=1; AL+hErEvQI0ebcCql4umWKWiA+nD1vV9Rq5CYxp5VULarXjdz0QW01L8Q5+BOuLQOR4XlPGOMtpq4mrT0r4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEie/MWaz2o+tuhoLxvyxUNouTYxI18p3vy4XDM2aTfIo0PEYhX
	u/73Ft6YSxCljnBRvqT6EfF6+HYk/irAj+4amaUbmlmUKqTHHyOly6Lz
X-Gm-Gg: AZFdTZfzADDQYUoKDQ7+Ijprrrd7MUvffQzI63ZEAaPtKOq6ornx9Sl9Yy/oTVZxp5o
	pV3XNlIRxrAQfSNMiw2IPki+YTuGrsq8G2U7l3ujc5V/TRYcPbWC5eQAmgDVA3hIBE/XdFA/K2N
	vAhHlWoYzztPpuQmYk4o6215VsKjkWbQxPZ/B0uz6zzgX7dhGqeCh8vebgvmp6QCkqh5EVKZ2zA
	SsI0Qo9rJ3tfpkD0QhKk8vg2N6plHek9txbN9AIvoUJJogVVmLLzgnfp0aibT1/g7Xc/yNh6shE
	GTKMJ2zLxGwA7Ipzwho3E8M3TVAz1U3FuKadtyNIIk2Fbl58RJDj5T+JCWTCRWJWM9IR85h3V3q
	r8KMiQHpcMpLPEiNRRfSJ3Qm/WXSL9OiZduodi54IWNPWydlkuA3ZJBcO0u2GwM+0A+Xsk0UCQo
	7d/WOpwbPUs8X8gS9+soMIOerKN8SzLWe4PX7Cj6LClHS7I04f/9z5SeJpVAnFZDd9dokcWhHTk
	6r8GO/PbVJq+YM5XKdg1isCy0LmG0oEz1E2l0Auclvya2hiW+VEhss7Jw4A+hC2Gl4OZHgIh2Su
	bnzz3KYD8/5P2ERpj50QW2KmNFDU583Sr1GI1tpQn7wsbOwvjwvj19dhDxSCLMAUYGrok3ECjk+
	2wINgQMYZBTCSCnIXze/Hj450A2Bnut4onQVxj2dGXGBxNHCiWwxck6KYkpMnGWTtB+/jpY0CCT
	z/6d4nD5ct227v56S+ZkRzpPLuzd6Tdr2HSDxbf1iiGg==
X-Received: by 2002:a05:7300:2d06:b0:386:a7f2:88e2 with SMTP id 5a478bee46e88-387521bed53mr3481671eec.23.1796401708210;
        Fri, 04 Dec 2026 08:28:28 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm9815193eec.8.2026.12.04.08.28.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:28:27 -0800 (PST)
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
Subject: [PATCH v3 2/6] iio: proximity: hx9023s: check the sampling frequency index
Date: Fri,  4 Dec 2026 21:57:59 +0530
Message-ID: <20261204162808.923774-3-kapoorarnav43@gmail.com>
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

hx9023s_get_samp_freq() uses the PRF_CFG register value as an index
into hx9023s_samp_freq_table[], which has 32 entries, without checking
it. The driver only writes valid indexes itself, but the configuration
file loaded by hx9023s_bin_load() writes arbitrary register/value pairs,
so PRF_CFG can hold any 8-bit value. Reading sampling_frequency then
reads past the end of the table and divides KILO by whatever it finds
there, which may be zero.

Return -EINVAL if the index is outside the table.

Fixes: e9ed97be4fcc ("iio: proximity: hx9023s: Added firmware file parsing functionality")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/hx9023s.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/iio/proximity/hx9023s.c b/drivers/iio/proximity/hx9023s.c
index 47b5d2675401..75873a09e5fe 100644
--- a/drivers/iio/proximity/hx9023s.c
+++ b/drivers/iio/proximity/hx9023s.c
@@ -682,6 +682,9 @@ static int hx9023s_get_samp_freq(struct hx9023s_data *data, int *val, int *val2)
 	if (ret)
 		return ret;
 
+	if (index >= ARRAY_SIZE(hx9023s_samp_freq_table))
+		return -EINVAL;
+
 	odr = hx9023s_samp_freq_table[index];
 	*val = KILO / odr;
 	*val2 = div_u64((KILO % odr) * MICRO, odr);
-- 
2.53.0

