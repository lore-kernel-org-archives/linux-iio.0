Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624163;
	b=5Iv/m2U1hFMpf9Jwiap7Gyqkf/SlerpPZI0Y9EF/tjeXP1GMFOz6H2AI2cyJsjFCPb4P
	 vuBfiRki5/L8+W4XjHIEvOzdZg+p+BqEHZ1eOGAdrdI7jCGthL6taJnnL0o0m/JEeAc0g
	 rjMwZfqBTOHxs7G4u/Z0QRe7T1UpMdIX0QIB300naOcWy4YYOrobRRsFfDmRhw0hs0WgD
	 CIH3sZtLnihuhMpCnasuZZA+VtdDlaiI/i3c1U0yZiWxr79kqw62o3O61QkfvLVFncdBO
	 puIaHgIbTYv9tSC4ctWimKtB91wqksznGN05IivSoJyTXNuLI4LynjjxEHpPv8pSykw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rUFbvIN/csKTWJXGn8qNg540ie4VMhRkSBCUAzxBg/U=;
	b=smYRJQpofR4Xgan/SLHYA1OPZQ2FHuRrf6ZSF4EJpf2UVSJMrU+ml82iegDlz8CgPNzZ
	 kDKXNK1l09cCJT0XMaLu5nLKPkrtM2NvTbL0DmCccNdvVPTj1BipwWKA04pQkUyHVL3m1
	 6hG0T73PZ6gZT4rCohfsKEag8YmE52OOvjZlE58euy8xm0wv+KE9YJzziKKm3D7Jbab9o
	 QJtzrjEM608byrkJvwMuvkjHSqld4rP1Qll0bEn14grjj60H3TS6EgPKGL3Sr87AOqIm9
	 2KgJB8SzBpRSielpGzwBaBszdK3/o6dTfWmwgqHEQRmd6sfU9Vzk6wugnwDkLoXKOLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I4Ub58yU;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACDD606A684
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 09:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EACDD606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I4Ub58yU
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a456f1491so2439164eec.1
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 01:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624162; x=1799228962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rUFbvIN/csKTWJXGn8qNg540ie4VMhRkSBCUAzxBg/U=;
        b=I4Ub58yUN1znXUtlmFvZc+lTKqsyk3x2bwjgVptfNtXU8OBExMwsiEi31wR30/Rteq
         dmltlfiRQ5nA8/WEU0YCdrTzK3osPqQJi99xr6OLLXXb2yvOLeOlVG0WH/EDXbbY24pk
         +OV4ev+sTpAiMnUQoonZO5o78H2xqRm4RFZ2D7jycoYrVj2do6kQ6+QrwIiRYSOmw0h/
         GdK9hvt6z8HlWzw6t1duKHZeP4GRgJ4vqBHX//jBnAEVCQTW3TA4jAhPTan/T6tqCmST
         TrWrGxQztDfdMGCXKfAQq0gKei2pDkNASrqqQKrXdUKRIYZsufphcZoVQXFQO42y0UhI
         QBtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624162; x=1799228962;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rUFbvIN/csKTWJXGn8qNg540ie4VMhRkSBCUAzxBg/U=;
        b=UZ2JB9RkrP1ml+WqvlIH40HH6hOH4oNYAOhirIPNUqfmB2ZW5JiRtvU/WiInU2IzmV
         yXAwZdn8TG/cI1JePcrG0iDE6L2kIwIb/zyiozIcdLIH41D61rUebyNAXPGbqrT93vOB
         7SnWcR9hbHj6OQDXYltPYgIDGOkcaRTCQvETpx6IuiF//qidzgVUZsZ1T45mBKMahm+t
         YnXm1Y0pGByrTonYvgJQSpeBLfcbM3vRaau57mAadrBqM+oB4T3hLClTXWH/YmmZF3Pb
         95sWAohOzNlDoGJuvmLCUPE51FcQWW9x7UBKxd4LkGhlzONCv6CPI2CQNmq7RMWNbngj
         8vzA==
X-Forwarded-Encrypted: i=1; AL+hErEIfJFJc3C+bUJzxgfVT7MF5c3XbXwT5/oG6tBTMrjifBjB7SZcoxszJsuqdpUru7ElzKtepPmKs2M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbhATHYYlPpeTVeMSj57BWSRioxsG+YES2UVrP2tEO2aE2lw7H
	Tu5SBBYddSD9pEYydTiMPnBUztjepjuB4D1SU5e6wpIdAyS9TDXK65tK
X-Gm-Gg: AZFdTZePc0COeGDgrpW3Q0RXl6mxqbCZ11jmobalIdAc/tDa2KKkhRyov0tswKJczrr
	L6D75nXTz7aE/l2AFU0WWImWCE3KfJBrLHPex2IXRmf3vKcOGf4CutUHRJzcq4r8/yF0PgK1hL8
	TDdLvlEkole41SCaPNnF1fTf224rB7QtCg3lClMS8htj2Fmdji7u8LuCksVSWvGsJH354eCOTAw
	3S7jDWSnxHy2jMAmdhq1IqGnkxMymO48LC8qWEl1+WfNeF4E1ln2feahxonxsYAsb/UosFD3YDH
	sTtTDvcUb3X7Gf4zm9wiMdLTh6aIQT7E5Rs1SkBBBDJ7Df+tbapoOBG04C7NiVp7eL0sTokFxe0
	twGXIIL+GZ4JaqEu6FRX8hX6kdA0kZKiBgDv9rSQwt+ZOntqEoHN2VapqwYZVM+/LmA7SDINBj3
	bCW040vU2Wz005kPJhjS4sXxVdKDce87eaiVUqF8YYm8BrN092IChjq4K+xIhyZXhcxtEy6s2b2
	v+SC3xKef+9E2LPjh1/Eg4jibOR8TO3gkH2ytwcNpJtNH6OW3kinJmyA0StOahWzYimr3MQus8+
	B1z/TBHlSFmYxykCsXTCQ1mo9C4T7m8fy8c2NAZgapkamklgr/Y8MGgDRFJrHGMSy9BrZSr3xQw
	/MVUak5zOp5h9tT0mgH+Or4SZVqcCZTRlz/lVcPFDi86OgaMrH6t70aW8KVu98NZFFZnS3QnDpa
	nwtdjtLMcC4i2nH9BwC5Q=
X-Received: by 2002:a05:693c:87d4:10b0:38d:32e6:865e with SMTP id 5a478bee46e88-38d32e68c68mr15631481eec.24.1798624162026;
        Wed, 30 Dec 2026 01:49:22 -0800 (PST)
Received: from mini.taild15e12.ts.net ([2804:14c:55:497e:a5e1:a65:ffbb:b3fa])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm60263673eec.27.2026.12.30.01.49.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 01:49:21 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 3/3] iio: imu: kmx61: fix runtime PM leak when event and trigger overlap
Date: Wed, 30 Dec 2026 06:48:56 -0300
Message-ID: <20261230094856.66025-4-grondon@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230094856.66025-1-grondon@gmail.com>
References: <20261230094856.66025-1-grondon@gmail.com>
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

The motion event and the any-motion trigger share an interrupt, and each
takes its own runtime PM reference when enabled. When one of them is
disabled while the other is still on, the interrupt has to stay enabled,
so the function returns early, but it does so without dropping the
reference. The usage count never goes back to 0 and the device no longer
suspends.

Drop the reference in both early return paths. This also clears acc_ps
while the accelerometer is still in use, as a raw read already does. That
is fine, because acc_ps only decides what to power up on a resume or when
another user comes in, and the remaining reference keeps the device from
suspending until then.

Fixes: fd3ae7a9f21c ("iio: imu: kmx61: Add support for any motion trigger")
Cc: stable@vger.kernel.org
Signed-off-by: Gabriel Rondon <grondon@gmail.com>
---
 drivers/iio/imu/kmx61.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iio/imu/kmx61.c b/drivers/iio/imu/kmx61.c
index 591881f..1326397 100644
--- a/drivers/iio/imu/kmx61.c
+++ b/drivers/iio/imu/kmx61.c
@@ -941,6 +941,7 @@ static int kmx61_write_event_config(struct iio_dev *indio_dev,
 
 	if (!state && data->motion_trig_on) {
 		data->ev_enable_state = false;
+		kmx61_set_power_state(data, false, KMX61_ACC);
 		return ret;
 	}
 
@@ -1013,6 +1014,7 @@ static int kmx61_data_rdy_trigger_set_state(struct iio_trigger *trig,
 
 	if (!state && data->ev_enable_state && data->motion_trig_on) {
 		data->motion_trig_on = false;
+		kmx61_set_power_state(data, false, KMX61_ACC);
 		return ret;
 	}
 
-- 
2.56.1

