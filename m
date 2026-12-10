Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909840;
	b=ZsOG/KU6CsF650D8IFOvqkm7H+q34LHbmNnLyKXpSquZryCMwRJF1HgMZhRpa81BvcM1
	 WJEJ4X5OdqXmDSY/UR3/IoH3D4Wka/EtYOkiB/73hjaLjHZS/Rc2FMaw+Ko/wUceAkVuD
	 kkj3rAwYJq9QFunjfC5dssmXv+dXEIsZVIDx/UJsvqkb8LXVl91PWsOOJ/jwSDwIsevlK
	 YM/PkjgGbMNdg1FQIH6ThX6lC12Ak8FXvepZt1jy/Y8rcBvR+1+5Z2U64VeFb3fvpRLTN
	 Qv2vB4NYjwzB/eUEVywWwAIaioQ7x832ODzLjLUTefb8/KOvROZzgHbJ9j3MVlufdwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GD0iOa8rxuBheRa/VNr5b+nlyRk2knw3XAoveVcxejk=;
	b=YF8vs2iaKSTsx7Ot5TraMM503spqFiO+CQAelpA4seQu5Q3BiVQFjJ2GEKc2GK54sz+w
	 Ml1kX57T2D0TjaH11pta50+fReKoCp4lqCBBkJfAD83qZ8SXgYjOH/ef3t0vQ+LnQKbYH
	 TDM0PGLY/S+flomqc/k8aEN4xxLbhTH4FeN06Fc5yfw+W7DqSrqUK0VYb/O3HvyVE0Qeu
	 5aWXD3+6QJaEd1Aw0xnPLhN6QyD5GTusKAvIJEXhuxV4w1pKGcXwdj2C2ajs18mHY04kj
	 +pzn/9ikMGE0qzGuqFt4QZu2CATkwVhcLibBFQS1ESGfT/q8jO4T5qrRbUFWJuLnZLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RtNUuPkD;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53BD5606A31D
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 13:37:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53BD5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RtNUuPkD
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so6188305e9.2
        for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 05:37:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796909839; x=1797514639; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GD0iOa8rxuBheRa/VNr5b+nlyRk2knw3XAoveVcxejk=;
        b=RtNUuPkDeDti3SkzNs4LDSWLNGGp1Z+hKt9vzScXfOctig+4RCS9cz3VCCOHSqowza
         QaQYtgo0YSAXKKf/65409eIHle3/Sy9IZI7Oo8ICdDWGd+TBDCsZYL5b1K1Nio0xak81
         qfdnH8sLZciyBTIFyV1viqLskn2SmDGBNpgw8fnO69HjJZ6R+r+LBrPA2aCF8NyfWa6+
         Pk3vGG5VzAi4LNz6TTjx1ci4J6BZV1eFh1OFTHwMZ54i7TQmIITi60rfgTy7LkdlqCBA
         XKpWfhMwbPV0JdmC31bTADOQ+hggsM89QnCczopSJaAzwjsyILLnYvHV79TY1a5qkr07
         v7Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796909839; x=1797514639;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GD0iOa8rxuBheRa/VNr5b+nlyRk2knw3XAoveVcxejk=;
        b=fp2HppOiivJ7VOahdjZAGSS1k5iaxkcysKg5sOmiCKq75kja84hrcC+yfNWdNrhWfI
         KcwkphSjGUS2hdVxqlCiBIUjgQQJzTC8o1q1b6ZjRiI1enI5G67wKAyntj4aJk4l8rY2
         mfJgkLvsU+U2UKiQ+3d/vsEYuLiNoO5wZiJ3QTBwpZTUAuq4btmTaZVrOiDWGZaxSuz2
         yhEuTEPwLWVPJvn/oovSmkAHGFhO+X16ogoZuHuFa6B5fDWHcIWgQwJ1NCmXY+QVVLf6
         V5Z1RM5tZOu/bNWzIfYDvZrfXRBaQQuAChzGdA0jilL27cqwJnsoPr4YT8mVLwJR9DiQ
         y5Qw==
X-Forwarded-Encrypted: i=1; AL+hErGYtcayAuzZUklzPzNchzutp+7xGeynXIvdVKMQBs9Z4H19f9UTukjNnG+0aV9dhubEjkozdRuvFuo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8SAzX2CSNvf0KnoZejrlk8miU+0EC4QeYCvegzQXZgrksDhk4N
	Z56U8/Yulr6o7p9qa4h/u7aM9R2kpeePdl1xocaOsVwx64ze3Bjaz3ay
X-Gm-Gg: AZFdTZdYHmux77+GB0lajXEYdnMtBlJCYSzke+Q94/f62odQ8osGyYE3Rz8TEk5L0fe
	k539oBh1p09UL5WWNoiAr6SOcyT9kQEBIC6lmsFxhveLFwmn7bF4P6j8OFGwHr/IkVlAkCgVG2C
	r5wipSKeLLmVRHkNvGryb0916b8CPKMivYtycCOZ4Ufl3oXOc3HVV3eEYUnbOZhwb8J6ByCMNxQ
	j4zPykS0482UBSG9xtbhITAY1OzeL79vOKqY8/38q5MKbeSXQYLQMIPaIKSC+YbW1KMwNoAMsJH
	cmcutQtz5jl6rm3KOAZPZrXfdYOVsGt/XQ6cT2hAhrKzCZX5gz+JsnX/OA5Gc+CNpNDL1LuNtAC
	t1V5eNLKH6KJzoOwifwbZ4RR0Mpe/AagKOVhEgH3/UGB5Nw4J/dBr7BLXSoNQJl8T5FnMlF1rw7
	0mUrLldU4xn5mQxdEkDJh1WpMvNNfHe7EMngbMtcl2JD94SVamt47Kve37Zh3WUCXZT6Q9R6xWa
	EA9iEZ63yarJ1ljdupyvF1UIerJuAAVywd/dYMGZmuNINtMf2So0XnrwQG2fC9MPuuRE1tbUD1Y
	IaZicciZn0mryK06SUgWmZd6Z5lVe06I6FuNvmJXThjO0HSaNynVyUQDoaDGGAdYSNSJQAX7jAw
	e
X-Received: by 2002:a05:600c:c172:b0:4bc:1bc5:6d72 with SMTP id 5b1f17b1804b1-4bc1bc5713bmr34234895e9.11.1796909838394;
        Thu, 10 Dec 2026 05:37:18 -0800 (PST)
Received: from legion.. ([5.43.81.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1db62484sm17821695e9.1.2026.12.10.05.37.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:37:18 -0800 (PST)
From: =?UTF-8?q?Adi=20Kadu=C5=A1i=C4=87?= <kadusicadi1@gmail.com>
To: =?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>
Cc: =?UTF-8?q?Adi=20Kadu=C5=A1i=C4=87?= <kadusicadi1@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	linux@analog.com,
	linux-iio@vger.kernel.org
Subject: [PATCH v2] iio: adc: ad_sigma_delta: use size_add() in ad_sigma_delta_clear_pending_event()
Date: Thu, 10 Dec 2026 14:37:03 +0100
Message-ID: <20261210133704.40399-1-kadusicadi1@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use size_add() for the kzalloc() size so an overflow saturates to
SIZE_MAX and the allocation fails instead of being too small.

This does not protect against a real issue. data_read_len is at most
UINT_MAX / 8 given it is the output of BITS_TO_BYTES(), which takes an
unsigned int as input, so the addition cannot overflow. The change
follows the best practice of using overflow helpers when computing
allocation sizes.

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Link: https://lore.kernel.org/all/avIEiKfQIOkjgaal@ashevche-desk.local/
Signed-off-by: Adi Kadušić <kadusicadi1@gmail.com>
---

v2: Explain in commit message that size_add usage here doesn't protect against
anything real but it's just a good practice, as suggested by Jonathan.

Link to v1: https://lore.kernel.org/linux-iio/20261210024705.31eb2680@jic23-hlaptop/T/#t

 drivers/iio/adc/ad_sigma_delta.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/adc/ad_sigma_delta.c b/drivers/iio/adc/ad_sigma_delta.c
index 8e96e88c9de6..10f7b949f3ec 100644
--- a/drivers/iio/adc/ad_sigma_delta.c
+++ b/drivers/iio/adc/ad_sigma_delta.c
@@ -18,6 +18,7 @@
 #include <linux/gpio/consumer.h>
 #include <linux/interrupt.h>
 #include <linux/module.h>
+#include <linux/overflow.h>
 #include <linux/property.h>
 #include <linux/slab.h>
 #include <linux/spi/offload/consumer.h>
@@ -312,7 +313,7 @@ static int ad_sigma_delta_clear_pending_event(struct ad_sigma_delta *sigma_delta
 	 * shorter than the reset procedure.
 	 */
 
-	u8 *data __free(kfree) = kzalloc(data_read_len + 1, GFP_KERNEL);
+	u8 *data __free(kfree) = kzalloc(size_add(data_read_len, 1), GFP_KERNEL);
 	if (!data)
 		return -ENOMEM;
 
-- 
2.43.0

