Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401730;
	b=mqihXcdtoGbA2bFYPqilvi2R49jbny4IFvsbLAZvidaJ9OJrl2k2M6hn00gQsqaOi+Em
	 VUQz7rk+UVRNVCfHjaEfZH63sWf7Um9HFAmA4zDJin8z055G0mm4gd5e/Bx/wTXY0pVTg
	 7IPcDsD/0NiEdTt1zhOhTh4p7j8SNQ5ut+IRp5yOBiH9SoZULQVhGMDf4T8uG3OzOAY04
	 EV9M9tNS1fPDni5mBQy4caGSSIaM+hftG1Vamx8eNuN3CU5LMgQ/VsTmcPUBF5Jg7B+jB
	 BlXVu8jS+BqQqw21bjuhm6Nt1MNRMNo54se+a64TRjSjjwA0GW/sClKJ+MnHcGqbCgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lqL1H4yZmPsRf9pBdSsl9yQOzkDNpyh6lra4V9sGsLo=;
	b=eqXfpmQCT9ow07Qeb5bLbccyFrRf8b85KS9icNKpJkHVlJTAmnT09UPiPpHhQhdQoGLt
	 KoRWeyJggw7St2MgKwPu+AxGqlxJyKTEcEHsoDXeVak9mFHLIc/ft7PxaezttSOkWt8O6
	 UG26s1PX6lKA0BxcAmj+aIzuIuMmGQai/vYL9ZXaOgNTFOyS9NaUrlyGed2q5shFFDGiC
	 Uce0ZphZ8RL36VX5dIkNmVO1iSDYdWDMb7PuLoofPNOhdA/qdYsG2QqgVbw9yK1IRU6O7
	 jW2ihcc6i+3BonajYVdnhJrWDsX3RCWaZdYy+HTd0tTo1FEIlCu+g6XhejUiABGPj+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fQ5kBds4;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70978606A68B
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 16:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70978606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fQ5kBds4
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38431138772so1584240eec.1
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 08:28:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796401729; x=1797006529; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lqL1H4yZmPsRf9pBdSsl9yQOzkDNpyh6lra4V9sGsLo=;
        b=fQ5kBds4BwHKeyDooVe9VNHGwp50rP4icyVjvZ9l3PUJgeXlDWWeY2nDeaemauJD1f
         4ssaNWnt6yXj3hMjkOYjX/gMEfgRzfKF1b9CFr5CLvJb8D1+PJfgRWwITUtfATlcnFTC
         V0undVdCCsDCJntkCWKvP+cELeBREo7v1m8X8ZkB2wKkNe5hNAlCxMpr9ANj9E3lq3lQ
         ZSiB7QnThKzNem6HzbUFlMOMDvRJkTZRNAcDIehYudETboPWBsUlySRAPkCPGL0xBUCs
         xSeVjcIpGnZDzELxUlTWLo2qKcXL3dgQvnthYJfmd/HRlq/SJrwPGxEQ0+EmyxYd/aAt
         xdLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401729; x=1797006529;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lqL1H4yZmPsRf9pBdSsl9yQOzkDNpyh6lra4V9sGsLo=;
        b=enbT7gzXHcXrpq2+VsGbWqzwK1pyJQbzVWnSFSvL6BwUiVpfZ2yI4RJGq3dFtgHXiF
         Z6kZwy4i1Wsq2HtbsjDH9MOSDiooyFokVrsM+5z7Hz7w/3QMvT1kpFZ5B6+JK8oP4l62
         Txf8iTkI6x3YhPw1jQ/EUEB1FwPQWkNQdySp1We4MVVGRDkxvaLMeWbvNcjJnAs8bdOq
         UUB3KztfrwOyQIAPRh/qhnmI4E50ZBpkAdML3RDtQcwl1CBECnB+ykkwALdDVnn4IJmo
         U55vGsBHk01Fw9BA7Unx6IGnVNsn4teeH+p97reBN8+cohLZp001XwS8ardh9PSZ+dJt
         j9Ew==
X-Forwarded-Encrypted: i=1; AL+hErGhin5OIdLPSoKR2EWGKFBMKV65mfLygx313jMVhp6fF438s1wHy/eXoo9aBbJTeRaPbqnMS8LVUHU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1XY7HQHBe/2rkAnvayaITf4zcIWC9DSKrXNlYEIdcyjCVWAz7
	qNzV5HpywpDj9FPWr0RNVvb/42yhyHmdSkupuG10s14f7uD7oHyvfxXO
X-Gm-Gg: AZFdTZe3rixtTmyRxsk1kGbQIwnPQDjtvcbGj9ioYylx9qfGtQZns5MjXeiL8dVNQWY
	B+MqN085f4MpP5/ODbTDQQr7gk9baStpgau95JGLr2Ddn+8MKox6sVKrOm2rb5rJzcz0NR2B/sl
	yYIsWEQqNkn69+XD0Q2B2wbjGDETAmOu3unesd9/AxKMz4CIkKJ7M3r7PhmcKoJLmiuqJ00yaID
	8VVF2/U1/F29GAYm9gZA8M5EzmwK1STpVZ0NzFIef8gIQRqEIbbo48/0CY0r38+d5RE+ieMLtVS
	4Z0T4LavpXfH2n0MpdQrfn/jTp4G3o5mJ0fuNo6PPjZ1vC+f00LTYwt5EbfPl3wWh7zyp7lN1Al
	KCyn8+ngwuDl4f9YPF4LWvaN0nh0zWw1+pNfnV1U2LD/Ggx1nrtj+YBowMA9vKRGx/bqB48HnBE
	ga96jL33vNop9mHhcvQsOwWwJNHKgrEFD4Srw0cj1lRo+BSmUaxY1WDsbpDVptTKhTWcJrhypQl
	w3fDrw69L8uMdHPp5VdNQD7QeXNbmMjLvehrtJdzA/3y/dAk0p6BUl1+No67KCTI9JJjEYAAWgW
	U9Dwy+UvmI6kLbsWAaGQy2LSGWC7Ti+JKciYOSFPxKehhDjxo87F7YzmnBBWc0BLFBlmnmPdaBY
	96zeUDJ11R9l+xFCTmOzlFJaKfN43GGbxbN0E7Kc08ur8LX/vs+J84df3GaBAxzn3Ftam+pWzTH
	SgbYjdFHbHaBaFheQWLaGLggJo80ytx9NRpQXqhl2KQQ==
X-Received: by 2002:a05:693c:821c:b0:387:2ecc:c5bc with SMTP id 5a478bee46e88-3875223f0d8mr2979745eec.41.1796401729138;
        Fri, 04 Dec 2026 08:28:49 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm9815193eec.8.2026.12.04.08.28.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:28:48 -0800 (PST)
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
Subject: [PATCH v3 6/6] iio: proximity: hx9023s: use plain division in get_samp_freq
Date: Fri,  4 Dec 2026 21:58:03 +0530
Message-ID: <20261204162808.923774-7-kapoorarnav43@gmail.com>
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

hx9023s_get_samp_freq() computes the fractional part of the sampling
frequency with div_u64(), but nothing here needs 64 bits: KILO % odr
is at most 1000, so the dividend is at most 10^9 and fits in an
unsigned long on 32-bit as well. Use a plain division, and drop the
linux/math64.h include, which has no other user left after the
previous patches.

No functional change.

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/hx9023s.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/iio/proximity/hx9023s.c b/drivers/iio/proximity/hx9023s.c
index e10463359522..5eb9f07f125a 100644
--- a/drivers/iio/proximity/hx9023s.c
+++ b/drivers/iio/proximity/hx9023s.c
@@ -18,7 +18,6 @@
 #include <linux/i2c.h>
 #include <linux/interrupt.h>
 #include <linux/irqreturn.h>
-#include <linux/math64.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/pm.h>
@@ -705,7 +704,7 @@ static int hx9023s_get_samp_freq(struct hx9023s_data *data, int *val, int *val2)
 
 	odr = hx9023s_samp_freq_table[index];
 	*val = KILO / odr;
-	*val2 = div_u64((KILO % odr) * MICRO, odr);
+	*val2 = (KILO % odr) * MICRO / odr;
 
 	return IIO_VAL_INT_PLUS_MICRO;
 }
-- 
2.53.0

