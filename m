Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974817;
	b=bMUQQHMf9biTr2c91QGg29q6s6RCfxxShUyl4xtakkfUOIWeslglwq0ZJ7VVuGPmJgrs
	 SflTildeXfDhyDo/l2FMKu8G3N1sHhsPeS3Rmbt5z6E7K9u93FInHN+YVQqYcL2foyUP/
	 I0qwqFnUuIhGI7047Y7qnfIccvH7j7nI8LrF483zCf5NpljhUMSUg2J4wvbreQO9S3qFq
	 tXtyRBMkDEe+6TS7jnVp8yO1fXrIbRCq73MF33HwVBVEfkFJjnfYrotcexDAvAJA9oFdU
	 0XzpHYSVCV/f5X2jLfH7skaS3NbWaZwTGapNkrxFXaFjmMexwu/lnfN5kyEVbezmw7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974817;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Gr7LGGo2RvNXrVtihgI8/xVtMuypux5uvxVHyRV87nw=;
	b=2UqcnKnLm0Uqq/t+pPqT+Sabdl0cOqvp6HEv6td4pPn4NPta++sxn9bRnDrpwnz2rZW+
	 yz5VGV3UPqohCMW3nZN+U3orHxfPZe5Ld7UoLsqX4VTniN3iiQKp+Ptkey9oNXnQ98cMH
	 YseybDcBIZ25HX0wCJl8Aqxz8C6fgBB9UhyiNYwOx1tV1Wc1kgkmaIjNJLiHSoWBAVJD+
	 kVKWi7qRjAnp0q2K8COR/4/e+uGBlclVVM9oBxe6N7B9DOhm4hftEZ1rhr4YF8u6CDTXV
	 QAlOQuhq4j7j8rd9U79glTzVU6gz4Jlpw/5HI6SlT1UnHAdxEkqF740Sive7aEowXTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nura.eco;
	spf=pass smtp.mailfrom=nura.eco;
	dkim=pass header.d=nura.eco header.i=@nura.eco header.a=rsa-sha256 header.s=key1 header.b=Oe1gbdLy;
	arc=none smtp.remote-ip=95.215.58.17
Received: from mta1.migadu.com (out-17.mta1.migadu.com [95.215.58.17])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52701606A334
	for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 21:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52701606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nura.eco
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nura.eco
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nura.eco header.i=@nura.eco header.a=rsa-sha256 header.s=key1 header.b=Oe1gbdLy
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=O/mUbPMuHreh4/yX+v1gOaR2LMSco/jDquyQGWkSoMc=;
 c=simple/simple; d=nura.eco;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797974814; v=1; x=1798579614;
 b=Oe1gbdLyuv0G8P9p/RCIpe5BxQm8kyONWBGN3N8lBPo+mH2W6ZMddhyFgHmVjQgJhS4taJ0Y
 +6kDMyNQlwCgFUj5M0hYHQSbTz/eCK+UcdfvBVzCpzuovI2au5ArQiR8ix6MaOZBy4h16Q9SoxO
 efUq2eoRshF57HDeFzWXwHc7nqznA1zIOWl8WpBm63fESKP3IZF6vodcBmXr/7Bd/Mc8OrwTY9g
 ixh/iRASoyD/6Yo0qJVVBJqW4WTmvnfRZbcTWAUPsq5vm3wyED24RchrNwgnmIkW3Gkiwhh+SDG
 MeJ1scUo0am2+7e2SuXcwHHIElmzuZVjbvT7MJ00OM08Q==
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 17d6ad8aca1d7052;
	Tue, 22 Dec 2026 21:26:53 +0000
X-Mizu-Trace-ID: 17d6ad8aca1d7052
X-Migadu-Flow: FLOW_OUT
From: Anton Bambura <jenneron@nura.eco>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org,
	~postmarketos/upstreaming@lists.sr.ht,
	Vivek Desai <aqemail@gmail.com>
Subject: [PATCH v1 0/1] input: adc-joystick: support IIO_CHAN_INFO_PROCESSED
Date: Tue, 22 Dec 2026 23:25:38 +0200
Message-ID: <20261222212539.695504-1-jenneron@nura.eco>
X-Mailer: git-send-email 2.56.1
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

Adds support for IIO_CHAN_INFO_PROCESSED in adc-joystick, tested on
AYN Odin handheld with qcom-spmi-adc5.

Anton Bambura (1):
  input: adc-joystick: support IIO_CHAN_INFO_PROCESSED

 drivers/input/joystick/adc-joystick.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

-- 
2.56.1

