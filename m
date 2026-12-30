Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624158;
	b=FO4H7eCihXeKj3VfHAJt/zVVl1Z1tQAY1RmlZlAPWgezGr5nnJupTZG/mhSfoGzSs5T0
	 65/xn3JBCFQZkSMZh4AsqlKP/HxTyD0Bzh6eicMud2BxALMy5TuSTmne6t7hN+cNlLzGY
	 yAD2O1uHda0qJ2Ei4qFejpni50PxnTCe119twzt8wxVTLPq19Fot5c1hOgnvWk8IqS/rY
	 EByewB3DEBKrA0X4CwT54duAELS8+yysKBRrV+z4x7hv3kiqQZ0gSIXITA5kLCQ8yaUtP
	 D0SsklrJaljK7rQWrnU301yiwKY7g3pIEAQ8aZc0Ekf5f/K4QeLr4DQ+8bY2jcQZyXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wgBkUngTDV9e+ZoSWFTi4Jk7PIvkJJuSc87ar26EIEY=;
	b=w6OhFMWSWV/Yb92U2hcYzrpM+T72EDyoAlhBBGO3si2ohwXRLHaO8AYmo4s8+OHxve0Y
	 BRQvH9hzbrserSnwM3UDsascXYpKsEjPk4t+Zwnll5p0Lg18nGLYsLUGc+60xFBXtMdun
	 cQ6K3UIme09QLBhVWtWdDzcNmXoo9S/jIE+2TBTxYYtpNLq6eozskbBuXRVDv8Vd2UeGz
	 GolbWy1rWyA05efKQ6VdNxZK9IYyTBp7jNckrsNNL9OczyXm5t39LcF5P7KqJB2U7P8Fd
	 YZ6jTySkeZJGAZQ6qcQC/w1E/l+669pdBloe1bL7pMIAyRTCG9vDwHHxb+aYektREYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GWzBtt+O;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC2DC606A684
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 09:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC2DC606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GWzBtt+O
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38abd922fc3so11040096eec.0
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 01:49:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624157; x=1799228957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wgBkUngTDV9e+ZoSWFTi4Jk7PIvkJJuSc87ar26EIEY=;
        b=GWzBtt+OpnbU8kuum811kFFwnIm/YfsGZSycYSSk9im5HKIH3kWRaNaZqyzYLx6e3o
         AVgqv1wXe6v91IfKCqwUCGLXeOX1+YktpJYybDtu+bBJ7OdSeKrlLMXUp6wbExjUNzWJ
         WDLZrKKJjC0i7aZq7SbBjiqThZGRxpUOICN6Qrw8mr1ZdEBtU1uac5xseH6fLAYmTgZC
         MCrSPXZjse9oVxv+W5zRgApBz3N1yclTFfOuKTq/rckL+H5h3GSDdQfXmc8HL+JPbKXN
         8ccLVe6nsM/tYPoMwJcMQbXPmEb4MC4grVW40i7B/7ykVwT/FM8LMMpnVuWxR7qJC4MA
         Azpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624157; x=1799228957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wgBkUngTDV9e+ZoSWFTi4Jk7PIvkJJuSc87ar26EIEY=;
        b=nmcOnfqFwDkqUKQkt5ynh/S1qV3qb0fSsdqlhexRkoJQ/uxtMZycOfezoO1/9Pcopz
         +GHaK/ZAWypkLw1nnQwe4P1WChXFbHDl/nkimSwhG8WaoveG+vLQAD5SQ6L1kBSXFSxa
         20DpIqxxyP1awrDBlWrhSDT2ZTsllR0itZP0la/lmIlPVEiov+gPCQ26BzZFfa9RsxCk
         G0s7qHURv1P7kGXp40D9HGcht6O6SM9LzzAhmhfJ3oB5yDUas/MZIwQShYqx0Zk27GBx
         +ysddumK3+0C1lWTDwMw0xjECIadpW1vXMAmAk0dNvEOu1dcCwnf48DPTn832VL8x2Oe
         ptew==
X-Forwarded-Encrypted: i=1; AL+hErGiiL26jwTc5PbTxIwUdXMKeOjDrdBlNM6Nxg/lR+Be2I3CS0TQzRXIfFgHQA6jjIxoBiLMpE9Ri7M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxPXvqmG3WwMgqWg5LMPlu3JQtZtSaJxuzF4FbKCQ7hyKuulOo
	8IVruoJMEv4X8+rzePz/pn7clZuzsNd9oidDXfjMBFQDmNYQ6M7pOL712Pe9/gGqobs=
X-Gm-Gg: AZFdTZdTQA4isyE/XHWh7u9QzabUkMwmrIZWgoSNtW1SLPDvYKC/kvaHfE4sR+NaXyl
	4hGdJ7NtJ73ex8HOlI7OErF0EKnRCe0mtnQwrqt7lnca84JQWY5hAptHrLbXwCxJGmHtgdG9k6q
	y6+u8X8vP0dU9F2j0Z0XoIJwpv8CQZtbo0mZHKx9YPJ//lp5Q7gS5nQu/vVli6E6QqChrveyxci
	2POOGdPxFMx/kxcKlZ5SuNd3ecjTQnUNXM+mJ28TokO5JEIhuOUaKKNqQdRNNVrmtWSFVLNpbRL
	scDrbKndXt2vrOaYqwQF543qn9OdAlcLzkmS9jH1ya9DRI0DdAVgE9MMQS+LXgh/Lu3tJj4bt7N
	4Y6uvYeQt19W24ZCsibjIYJiGmaIFrRmEniEZ2QscAElZQuFer9u4zY2T1DAZvOHfZ4U1m/QsdS
	WraGAu87S8R1kE5y8woE90RASCixzObER5Tq6QpwbU9nppXrLvNghvFlG9N0ti8v7ZM8LjuQvCm
	2IeJD9sGXMbKztztf4ZNYjdCq+dEsanDFT2M1MCiWJak06RgRvO4CbxvPVt2TlZ9GBe4aZPlMHr
	sHB7iOhrCtvXuRWQLawk3R/vDLQUPTugC/plVtEurHaBO2CjI+0Ycs5hUT6UngmwodpD4j0jpQC
	SO7qdNSs5UwK8gME6cZX/+NgZyT7sxNsJa6AZHRXBHJWfqGx0WCZ5i+UWmfMRCP4V++q0xYstcr
	qzCLXsU4ZtkD8ZKAsCN9Y=
X-Received: by 2002:a05:7300:dc11:b0:376:13e5:e8fe with SMTP id 5a478bee46e88-38b181e7552mr36158269eec.3.1798624156670;
        Wed, 30 Dec 2026 01:49:16 -0800 (PST)
Received: from mini.taild15e12.ts.net ([2804:14c:55:497e:a5e1:a65:ffbb:b3fa])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm60263673eec.27.2026.12.30.01.49.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 01:49:16 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/3] iio: imu: kmx61: take the lock before checking ev_enable_state
Date: Wed, 30 Dec 2026 06:48:55 -0300
Message-ID: <20261230094856.66025-3-grondon@gmail.com>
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

kmx61_write_event_config() compares the requested state against
data->ev_enable_state before acquiring data->lock. Each axis and direction
has its own event enable attribute, but all of them share ev_enable_state,
so two concurrent enables can both pass the check and then each take a
runtime PM reference.

Only one reference is dropped on disable, as further disables return
early, so the usage count never goes back to 0 and the device no longer
suspends.

Do the check with the lock held.

Fixes: fd3ae7a9f21c ("iio: imu: kmx61: Add support for any motion trigger")
Cc: stable@vger.kernel.org
Signed-off-by: Gabriel Rondon <grondon@gmail.com>
---
 drivers/iio/imu/kmx61.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/imu/kmx61.c b/drivers/iio/imu/kmx61.c
index f7e44a9..591881f 100644
--- a/drivers/iio/imu/kmx61.c
+++ b/drivers/iio/imu/kmx61.c
@@ -934,11 +934,11 @@ static int kmx61_write_event_config(struct iio_dev *indio_dev,
 	struct kmx61_data *data = kmx61_get_data(indio_dev);
 	int ret = 0;
 
+	guard(mutex)(&data->lock);
+
 	if (state == data->ev_enable_state)
 		return 0;
 
-	guard(mutex)(&data->lock);
-
 	if (!state && data->motion_trig_on) {
 		data->ev_enable_state = false;
 		return ret;
-- 
2.56.1

