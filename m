Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401947;
	b=Y4EZeN6X0mkFWfq5zqWZwSznu7H4aCRxz8V8E6xgEwCC7O7eQXaVFnxEenWFHmJ5Hk5E
	 zQguAs+PBnPX+CIbjPpfOW95skUKIvCFu3wp7cnvLNhTQau7byeoAVJ+mLu/WMIlI09cw
	 igFaDkCRV3faYJkatejCRVhLFm+3oCE075xrTl0+G3TlfIWk2U7pLBhzxjTXFLT5o5O+V
	 QnmfVd0TEIJXakRtik2JFDpJK+Bs0xdoPSI/aWFeT70VmfBq3JrctzVACsyzcSixnuowf
	 yQDEotxLLdloGakOtE/wONKuxx4P8Rv6Jr2YoDmiXPfsj56X3iIrvaBmJmU935Yyexw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dEjOZ+PQoal45OjlxvKMlMOLwXDUpEXjpIKwDu5WzB8=;
	b=wkLm6nVM8tNGHpXG+P3DLHsQBeTUBMMuzjNDroSgPeXfcszA1OT/RpzzqdXakf+hmTgp
	 19579qMWFEOl+7oUSin0SpPFtW7kP1TWI5xf/9DEr5QEqqU0TCAx1UMQSthJ7uSgjvLkv
	 p9mVIklbF3k1AJp6VuRK2KuxMbREiXSQFIQppDi/zOPqCekZNXerI/m0oMdAjHPLLTRNe
	 hlqtlcqRdgVl2bu/6oUeFZ67NBm9El7zeLxqMBB8uleNTdsS0w0TI8hOQv8Ajq3mpOCnQ
	 FHDWMriKmTBsWbnoCYXlPbEMNcErC9nyjPY0SKdY55sH+MZvFi2uLD9PnBxxOgc/DwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Na/RiRTy";
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4041F606A330
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 16:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4041F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Na/RiRTy
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1970676c88.1
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 08:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796401946; x=1797006746; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dEjOZ+PQoal45OjlxvKMlMOLwXDUpEXjpIKwDu5WzB8=;
        b=Na/RiRTyQNZqUBxkKK7MTQXMwlzlj9Y0EoUTs/nLvqXgXgqxe4phAL6oH3TheZrQUg
         qsDOwouTFYPsUiXIpWmHeLPgqPZ3mBBbYN7bljdQZaE8AtYU+a91ywsWG6Kw+5eHL1K0
         99+/RzxVp38TE9FSMi8lTS6zilT1wRJziWtS8xdKn0lAESoa8Yp1419iMuu6j/QMYDDq
         Hgvcv7AASncB74Bd8qeqp4SAPpTVgljeqiLxD471RDSP9aziGz+3kJgvVNilskwcOxmC
         3qOkERy/yltKbskacmNYRASCzpbsKFj2ubAOrFgxSfwpHtMfkJQrBLJyv2tr5lx49oci
         x+hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401946; x=1797006746;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dEjOZ+PQoal45OjlxvKMlMOLwXDUpEXjpIKwDu5WzB8=;
        b=DnKZ74ckfb3HaP8t5ppArfZGIv5n6ZPmqx9hz4L6bVLY+h1oHvSNC6v4wSjoUtVzsX
         3mePadlbI3PNyIknxHKM2HhQPxYqaYefFoYNkr9sn8DqkO75cjokFBc+dnCAi0oUn2DB
         i57XJtdRQS5e5kyqqtKvF2DDGYscOukfY7Ajh19AUD6t/eQaXg1ILOkOlVZQugDxTrLX
         8o231tuTxcYONusnOYxRreKaFzw5hvJ8guxnEUO/MGPvP9SNPoIXVWrpRCSSMgCwE9Iw
         BusHGfozeazuVM1xtoS3cS/jKp9XdmL1GvaXTA552ocvnlPyLPpTER3wrzP+HETHzp3c
         nkXg==
X-Forwarded-Encrypted: i=1; AL+hErE+0gbj6Y1EPNiqTc4T9fS9WsuXEGBe+Lv0Zv0dU/lb3EihCr51UBQz70DEJ2YCD4OCrBKzPikt8DY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQoOmI1vNblrpsrFJp++JAm7cGpteuWknHm7+RHeIMMUqwQX01
	vHX/6zJEKkDYKSDZ9zeTmieoAcgTqyhgwWYMUQs8DuuLHVpkwji+6hw4
X-Gm-Gg: AZFdTZe83bBTytHunvJuC6vpH1XlrVb6vCcVz89OzmJEpJ5s+IV/s8bvW3f6U7bvs09
	zO5ifs/fSpxRExqGjMaXklSCU3DT2o7GoG5XZez86SDYDCtPsE56pbfxrfS0u9ht9aIAJuvL6W2
	R/2gbVXApABqoNBdA+5pCMrBiGu7JjR2mylFF1R00zFrqWS/pHWWigyltKfi3K78KW/XVoAXM8i
	/QbkvThe1j16fY0sqFwXKjq02KKHKUg3KiJiQwF5GpvPL8dR+jb8l4hlNshuQJq4s+GsGcToDlq
	nJIVBGzBjn4xK3EoC8e4hA4ieyD6+myf92uVmzEpy/LcxK/QWFRY+UnVBXgUAHTyLUheN9T68VO
	qz/gKV+o8OYLJAbafGQb/rmYJrqHahvPYVaiMFQ74XvdQPL7gbJA8ZlEFIj+mMSS4ObOGh6iAxP
	gmdAf8uJOjfV1LICNUTf1fut7cow3DX6xnvyFQw5kHkGW+N7RwHqOX5XdsOm2IKPi8Cs+Ip1dVE
	uR2pLbYiALQafSkIpeATsbdPTV/h/SoZddOmEvmi3NXYLn4kOywK1h+fCEQExYgpjCAdaocbGRz
	8SNcZCyb06YKZSWbH0aQWrq0vzU7wJOmqlyMU8w1zjyurd94Or6xZs+ukHjsK4bohsBo90okyQv
	ASx+vXC69Aq7W7X6f7TXrHtlYuISlWIhyAVgY60T1AxTKvh+ROofc2iC98B9nkCj20l1hbvRTQ+
	J0OC0IVdSXJ9P+260elrjJpKCcHvMNR3vgHIb/YwTfuQ==
X-Received: by 2002:a05:693c:830d:b0:386:c4bd:7ff0 with SMTP id 5a478bee46e88-3875212957fmr2357662eec.13.1796401946191;
        Fri, 04 Dec 2026 08:32:26 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm10070507eec.19.2026.12.04.08.32.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:32:25 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Gwendal Grignou <gwendal@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH 3/3] iio: proximity: sx9360: reject fractional event values
Date: Fri,  4 Dec 2026 22:01:58 +0530
Message-ID: <20261204163201.924347-4-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204163201.924347-1-kapoorarnav43@gmail.com>
References: <20261204163201.924347-1-kapoorarnav43@gmail.com>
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

sx9360_write_event_val() ignores val2. The threshold, period and hysteresis
are all integers and are read back as IIO_VAL_INT, but the core parses
writes as IIO_VAL_INT_PLUS_MICRO, so a write like 1.5 is silently stored
as 1 and -0.999999 is taken as 0.

Return -EINVAL when val2 is not zero.

Suggested-by: Jonathan Cameron <jic23@kernel.org>
Fixes: 1cdb4c47f7f5 ("iio:proximity:sx9360: Add sx9360 support")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/sx9360.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/proximity/sx9360.c b/drivers/iio/proximity/sx9360.c
index b50bdc293934..1fcf270ce5cf 100644
--- a/drivers/iio/proximity/sx9360.c
+++ b/drivers/iio/proximity/sx9360.c
@@ -599,6 +599,10 @@ static int sx9360_write_event_val(struct iio_dev *indio_dev,
 	if (chan->type != IIO_PROXIMITY)
 		return -EINVAL;
 
+	/* All event values are integers */
+	if (val2)
+		return -EINVAL;
+
 	switch (info) {
 	case IIO_EV_INFO_VALUE:
 		return sx9360_write_thresh(data, val);
-- 
2.53.0

