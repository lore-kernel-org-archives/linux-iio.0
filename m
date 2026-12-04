Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401714;
	b=nK0778nNWXbtHaK5vxFcOMP4ytxuE7jUzOufJX5Lcp4yhUGnd5VPYxP0a+A0CHWCUe/j
	 rhJmTtH8DVez2DMcRSUZYLC+IbXsACqFVaEQzkW4P61zbask5ApHwNly37icObDa5aP5x
	 iCTxa1JjNQ3fxxZAw2Aa0sU71AhXaWMgFtS6Eh+dP6dPL4M3osYyY9VI+1RGWaI3T7AB3
	 cKMmczuD+7Ls4C0i9vUTf7kV8DmlAQYKkwJ3SeYQNcRpPCN7Y97uCbhszsFHzuiGksmOe
	 mkGM0RmSE5K4ML+YFX9hSJpKefW1BHDsT6y1SJzIyzmDeX/Gf6Hh9hCwD8q0nD0zOTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9Up0BjY3tuOCx7btM8Io08fYSfHpqQMxd73o//OmfIs=;
	b=chcl+43fSSdSS3HRU8CrMETeDVGGRQIGRA5QGFY0hzGJoK1VU7ktuW9nauphnPeqzUsm
	 Z6XmzI0j2z0W1JA4xjhBIp1wUxPbVwbl0owufYaJUU7+hy6NxtoUvrW26VCdaNd76q8fn
	 34SuZ4WXko9Vkq18grnvFRLmwAIwrvjK819Ct2/DnzCJsrUTQsWpe8vBnJcxwA5aHiLvx
	 vS/+R1jRlXvvLVh+pm6ytbNQE9PkQ92v7EiPaPS8fgkJ2zIpfP0ppUP5nltccqJGEoKbz
	 rUVJwfGfHacRfntpnt8kfxAVzfy2cGJLDdtKiebjutsWfQit2WmWUvqgURDnklLb7mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=refOUZ+3;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86B5B606A33A
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 16:28:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86B5B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=refOUZ+3
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386ab9ab619so1823606eec.1
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 08:28:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796401714; x=1797006514; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Up0BjY3tuOCx7btM8Io08fYSfHpqQMxd73o//OmfIs=;
        b=refOUZ+3ERSw54j6zhCQbiyBB7gNjB3pE/aeUyU33yFXdoVepLV0xZZxq8INSv9ENP
         uGdXK+/KteoYrvXnJjMKy7DZNPRRRN3AhSMDTfg2QaUCMgSdLtKvX4t1abpax5OeSbwt
         l8bSqZCjGc/bjWoGS/QV/eH0v/pf3dEN1EMq6K0epR+sCQq4t3kev5ALdSXxrysy/eWe
         Bocoha1ZyoJoEiJSCszVF/9QNiYYrHK6pEWek4oz6ioSVyEtLsTrqGexvkQwbL9+k/hn
         /OTBL5FLbG/CKmjdsNVzC0qWLjDPXHz1qbZXKL19jq3xUkG8I9ZHEeoRad9/msKAPbGU
         aw2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401714; x=1797006514;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9Up0BjY3tuOCx7btM8Io08fYSfHpqQMxd73o//OmfIs=;
        b=xl5Cu+hhqOgeDQr4ti4kM0fXXYf0+lYg55F2zOPPnFknZrv5FlxWeJKqJwarRVlMUY
         kaubR1pskhd0q4e2ri+34ic/sWK/S1tOHfIa6UlVn3+sVHQUusXe3iTvKrt5/fKb5EDv
         vzOsMwzu/nYypRTaJXMpecEqZq4/9NcvEFOL3uOvFlBscvTgsQc+qcZNewvk97JUDR2H
         f0CBqe5id9ariIr0Jqk/OD88PX3zzwEzCqWh4yX5k+Ft+X636uAQm3iLB+7fSkJpXCb0
         eHsPoJ7oAkbIUtGhphiwJSY7/+tFOOj4/U6gZonbCvpXZeVhD4f4yAkz/kf5ZnHWeQwp
         31Nw==
X-Forwarded-Encrypted: i=1; AL+hErFBladiBwZJgyu1qTAyH7n5JvzhojygY7KFsIEVBu6cFjzWJrr5Fmr/nigFdPNxfKf4evya9f6FeQE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFO8iq2XFqP5V/nkj1M070Zu02acnpx1eNj09aNleosXVdsC28P
	OpHBPya7mzTVx2UmBSeiDJnka48OvLSmeTedMt1czCXXGq30KTx6vIRJ
X-Gm-Gg: AZFdTZf6DvKv4ScngJmSw91qFZyq4OvXQks6b9VVD0DgTppW9RLL3dRc6VoVuD/QvtZ
	t6AbUJpI5r8yggwzn36farjFNAGnUqo8m5p6IN3M8zgIEuNYqutXqqZeaNO1Hto5MJs+Dy9U4iV
	+5S0m/ZTmwLhYN19MHVgtg7TZLO4uB3OB8Z76fRSAJEqMDrQzLtvzO6enYaN3P4mlTaoNDHbS8y
	+qGOEvsG7ru0VesengFgK/nMw3mAxdujZbT6EJ6+qHH0M+PXWPjSUNjB3ooPoiRCaNCPwan1g6J
	31BWNxndJ4EzGYg2y1fihSuUHArLwguDs/sBdiLcNComCX2xFXCJ5oMiBjpXLwjSAJOdyu3U/ad
	dK4OmN/Vz+WrQq7aEnzKyvYi+rFlfftjgk3ptmEePhkNZi9MKEI+AqfVdOg1N9YdtPzSWV9zIYk
	unLUDmasahHqduD6jIKbuwJ+Muisg8xJ5fagsz8a47v+57UbXESizLiKinXwjNZZK27xozpLoNH
	MEmGMSnpxF/bwBhUA0QBJ1+eds22g5VtBjcMIE9hA9JHeLx8awpPtLFg2AyK1Znnylv+mniMU9R
	QXawTsS7v24Z0qFXokXseO0fhnrVSUms4CZRZqeQtJFUiURpkOIgJxgg6JHT5HzQi72zV1cemzD
	ancwlhzih7DAguLx1JW3xEH+JgHu2JHfKSxWb3KMdXKCts8+LEgynuxGBNER2HsX121yhVz1RwY
	t2Qmfpld0sngvcNiMR5L0b+dLyGSpj6O4A4DBFc1c5uQ==
X-Received: by 2002:a05:7300:b214:b0:380:f32e:d257 with SMTP id 5a478bee46e88-387520b0e11mr3012914eec.13.1796401713478;
        Fri, 04 Dec 2026 08:28:33 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm9815193eec.8.2026.12.04.08.28.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:28:33 -0800 (PST)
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
Subject: [PATCH v3 3/6] iio: proximity: hx9023s: re-enable interrupts on resume for events
Date: Fri,  4 Dec 2026 21:58:00 +0530
Message-ID: <20261204162808.923774-4-kapoorarnav43@gmail.com>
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

The chip interrupts are enabled at probe (INTERRUPT_CFG = 0xff in the
register defaults) and stay enabled while only threshold events are in
use. hx9023s_suspend() disables them, but hx9023s_resume() re-enables
them only if the data-ready trigger is enabled. With events enabled and
no buffer running, the interrupts therefore stay off after the first
suspend/resume cycle and no proximity event is reported any more, until
a buffer is started.

Re-enable the interrupts on resume if any event is enabled as well.

Fixes: 60df548277b7 ("iio: proximity: Add driver support for TYHX's HX9023S capacitive proximity sensor")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/hx9023s.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/proximity/hx9023s.c b/drivers/iio/proximity/hx9023s.c
index 75873a09e5fe..ad1944bf6f6d 100644
--- a/drivers/iio/proximity/hx9023s.c
+++ b/drivers/iio/proximity/hx9023s.c
@@ -1198,7 +1198,7 @@ static int hx9023s_resume(struct device *dev)
 	struct hx9023s_data *data = iio_priv(dev_get_drvdata(dev));
 
 	guard(mutex)(&data->mutex);
-	if (data->trigger_enabled)
+	if (data->trigger_enabled || data->chan_event)
 		hx9023s_interrupt_enable(data);
 
 	return 0;
-- 
2.53.0

