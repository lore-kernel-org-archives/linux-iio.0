Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769370;
	b=osHqVkXbjIIieU29rnDZ+wGBBrw7xGS3uLcM0XIECZRIAULbXKTiEhG8yvqgrAiBHTza
	 ao7Q428Crf4bRg0hO/EcNF4yJ4Osihzir1lArd4Qa9rnmNwX9k3VjNorX9w1l0fZ49+g7
	 Uas1bEsNndvhIFC00nEQMk4tKfyn6UTzCtsb7HNyFWoTyzhegfI/00yuYooXf6Mpxggyy
	 05UTXR08UAnjzpN/ri3RCVIGDQ8I6/wtrtXaNoAgKSZtxkXUP/yMB8VczzPC0saLdr0Vj
	 /4ErjZ7YMrSCt0UHi5bisio+UCZxT/rvhrBNh6fNds0QmBOnevNsZXM5diwUrNPohwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=qQzkr7saW6oIG8+MKl2B/qyVlACLrxYURPSEZFmrmfk=;
	b=p9HHwkjs7CPrp+hHE4Te3MpUaxDE/ma/7fLAyqcQAdTI3Wkgx2r8BtMejbudIZ37biuo
	 8kf8l0r3UBn0/Q76Capy/gN53sREnVcwUn26wbRQ7s7VPQw4Y6bcnKCpe7rjLZ9zVijyU
	 ffq3dj8Ch6NhP6tKwK9qatVxqEHkInX7wY0vvrs9wnt7BnqG7sfBuQTfNEdmTRAmHhBt6
	 PkVbBWhjwyjdJhs4mTUPYNxiV0orjRmft8mCiRYX/WFFHRz7BvFXm9gmd/sCPXLiFqNi5
	 ae9+YAvX9vfZud1e0Zg0/bVkMFQoRKL0sFRNq81XyL9rT9yCkah+KqdiGKyNtxIwqsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uQmcmclt;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8635606A31A
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 12:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8635606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uQmcmclt
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso20745865e9.2
        for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 04:22:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797769368; x=1798374168; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qQzkr7saW6oIG8+MKl2B/qyVlACLrxYURPSEZFmrmfk=;
        b=uQmcmcltPpKGKF/qqgg2li0n3jURqrgWlWOqqTvRcYMXlNuacsn/2vnt7F3ZdnmPF6
         4RYI5pV3bLXV2R/oOSjaL2LNXhdndyHbvhVsmL+eRrt7wJQSsMDCEXWRG8m+F9j8sAMQ
         BGDDHQogCH08eHOjb7jWsi2S7IYUcHnseaAZ6VcwYVmb4nHNXHnji6zNZlbP3s65dJKG
         vL/pVpNPO2Zyfdiifly7N6lrYPUYSloAOy2dUh8YWVgdXO0M8H4UXANj0K6B4NxhpCF+
         wSa/+p/k0OhK2q2VjYDkOZenHZ2ZwfVxxVqPg63PhNYaM2zT+VGmJ2cBAYqNPnfttZul
         fQ7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769368; x=1798374168;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qQzkr7saW6oIG8+MKl2B/qyVlACLrxYURPSEZFmrmfk=;
        b=COeByzGTuNU1/EAKdnlaACoCRFYrxV10/e13iTMjndF5kVYzjc8MhzhEs3/KQjD9cW
         hyfwi1KTZ0fWWTmuV24yee2x7wLL/wChQ5U6KUJrDw5qx33ESoIIfPFPfTU2oaVRW+Bf
         V4E/IRB1HnErUFGlWhELhbUFBXEXdD6BV18PhBrk58ItvOkPdlHhJBpeSPiCkLMJdWoH
         zwBV0bz62BnvDraN0ZQWj7wQ1+JAqbKGBolbK3uvDu2ZSIZWpauo4kQxsknoc3DomIN6
         udSmt3e6Ecz74gUPyM3Wu/ak0GhDj5oJXRYDqPOuxjawRDiJ+d2O/eIv6nueANsiKJ9j
         Pv/Q==
X-Gm-Message-State: AB4q+uF4Fy6JAgguM6ym/b2d/De9QlQzTSr+YwDmQcUh2ufNEOg5tzj0
	QVR19P0k406YHVkKPGJIMkE669tH7SJPuGjQgDNrbldO1R7CEC/sRaKZHi9vtjpI
X-Gm-Gg: AZFdTZdDghlY7HzNjBn8dyq3O2FmXnK8ghMcMNVniGRjGDaRGvBmlig625hy/RxVEUV
	3P/eY+PeV/eE3qwU9BBh4gViiulRHfLYblD+TtxSJyeZshPFu5gp+hbDrI6IuFoC+rQt2swxD/w
	6Wb11R1w4Td0JO7FE+oco15FI2bZGKDwkIxvqVAXOevAxnfTA/4C5iEFbPNqbK9wKfUuHPdP4v4
	i/Or3CBIcFVl6LbuEZcW8sg0hP5yF40qYpmf763FW79Vkh3uLRftNXF11fZ0NgR/yvkVb6z4yCY
	vPjuqwGCOXEslzMVL2MEHtFF0NsF4KXt7YlIWOzJ+tm4feiIwVR/iUvLl6z331zLBV6VIbgHdxU
	hmc+VfNqcM6kNAgkHFc7BtcINgWnRk7uDtiCuBLyj/ai6+nk8HU52HkGJnQVvBvCrdzwLyPnlT/
	E0jNktBQTgqhfc+xb5RcKsOVaCP7ESS+n98luZrSDUEyvQi6yGuWCVjdGhI7HEL1bwFJ1KLhM/O
	hbP/aEYcYB7i306FX393yxR6wpqT4y4tlpHN6d+qchEeRGuS4uAy3ltcBi5uHoFL4bb9LcBA+Zs
	J3kc8U0KLUyR+DmU6DUq9MV/rGiurOTutrgDqBksmdR+DVjWgXntNb0+uwW1DIgKiABw1Lm7
X-Received: by 2002:a05:600c:46ce:b0:4a2:59:f568 with SMTP id 5b1f17b1804b1-4bdb28b6f31mr73929655e9.14.1797769368191;
        Sun, 20 Dec 2026 04:22:48 -0800 (PST)
Received: from [192.168.100.235] ([154.182.98.151])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0354sm9900479f8f.41.2026.12.20.04.22.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:22:47 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Sun, 20 Dec 2026 14:21:16 +0200
Subject: [PATCH v7 02/10] iio: trigger: document that
 iio_trigger_unregister() is not NULL-aware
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
Message-Id: <20261220-at91-adc-v7-v7-2-9ef936d4e3d9@gmail.com>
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
 Andy Shevchenko <andriy.shevchenko@intel.com>, 
 Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797769358; l=1049;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=XQeCpywarMCmkXm8BhRX11RHArNYEE9iGLxnDQLzCC0=;
 b=MdvLj4E//rSqgOwAAOHRDX0LqUrPRCPBk9bkWX2ofp55y1ZAaPDEUAUOBmIQQefWvB6RBlaRU
 bOhtOS/Xq80BWRAQ7SlUKIPrACVJYa4+IYkDcg4QLRTVHBCqNKx7A0Y
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=

iio_trigger_unregister() dereferences its argument without a NULL check,
so it must only be called for a trigger that was successfully registered.

Document this so that callers do not assume that unregistering an
unallocated trigger is silently ignored.

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 include/linux/iio/trigger.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/linux/iio/trigger.h b/include/linux/iio/trigger.h
index bce3b1788199..217d23f3ea22 100644
--- a/include/linux/iio/trigger.h
+++ b/include/linux/iio/trigger.h
@@ -139,6 +139,9 @@ int devm_iio_trigger_register(struct device *dev,
 /**
  * iio_trigger_unregister() - unregister a trigger from the core
  * @trig_info:	trigger to be unregistered
+ *
+ * This function does not check for NULL pointers.
+ * Callers must only pass successfully registered triggers.
  **/
 void iio_trigger_unregister(struct iio_trigger *trig_info);
 

-- 
2.56.1

