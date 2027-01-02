Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798891975;
	b=Ek+XUDXb3/DRixKWW5vErtlt4m5cSpvAhfj4FcOJ/xRrjVOl3EIJ0zfE+kxRD5UdzGxb
	 h7maqG2YS0Xxi20zulvMeC84tunt1VAoq5RvJaI+ioGhQSU4MF/u+aVztOfwVNCf9Hut9
	 Hl5ZNqCVOuupT6o+KCEnyM9awr8Jci/z+PZgfNCPKGC77e7KeXaz5kj/0NLlOh3k52GNi
	 o6bbMETwn4TlxPeo0RujndXemgGUnopH5vgvojYOzizOXRXcRUKyChmqthBFPGE3yCXNK
	 pSErj+sFPLSyOdrXA9pbtIdNdEHQP5YOM+SI5HP/P1WvQHu1PskbijW65RXrWs1ThwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798891975;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Y3QfHPsAteLF0jWd00ljq9mqF9xlNkw0m//mvCE09f8=;
	b=Cs+0KUyFMsb/8qSPKCHjrZD2FIyXfhEF0zOur1KKxe7WWQwcI+n0Agf3nJm2Gr29hfy+
	 4hEAv6fxC7FPFS62CSo3R5rzzuGpZuenNRelPpbNeTcH7cA7BRcdzRRDBGnktXPdhS1Hd
	 n6n2YD7+d3fpm4ezAloG98mCNex69+zTLhUfZox4lnjxU0LxodlspYuTmu+Et/bxFoobd
	 Qr+0+2JYXy7IB5RnfDQfybk+ZsJjjmwiqP+XKu1wFSYgXRg+/Hc6CpM7+mUNLQZKCDLIh
	 uODPXFaeBNEzJOdVUdUizlQjlfnKwn3sUM58Xrzl/nhiledzrJWAxV5PrrtvRI+V1qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nura.eco;
	spf=pass smtp.mailfrom=nura.eco;
	dkim=pass header.d=nura.eco header.i=@nura.eco header.a=rsa-sha256 header.s=key1 header.b=T61oSZxw;
	arc=none smtp.remote-ip=91.218.175.224
Received: from out-224.mta0.migadu.com (out-224.mta0.migadu.com [91.218.175.224])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C100606A683
	for <linux-iio@vger.kernel.org>; Sat,  2 Jan 2027 12:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C100606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nura.eco
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nura.eco
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nura.eco header.i=@nura.eco header.a=rsa-sha256 header.s=key1 header.b=T61oSZxw
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BKcER3J+8pftDFOz84dkujSqwlfBOgTHa6jqaf31jkg=;
 c=simple/simple; d=nura.eco;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798891972; v=1; x=1799496772;
 b=T61oSZxwqShEqn+ZeYP3DiH+BnwUGWVcoDHUAs6cGta/W5wdX9Lw3r9jdA3Y5qdoxPLB9kVk
 gcyvfrxNTeOWvS30Z4bowmbFTXqEqvYDrPHLmX0MFLWrK02ekWBJzU2jCT5wA0qv7Ih9ZNWN5C0
 +q2CR2ojq3vUFDT/sQw7cYuNqidkwsbVw52+RWawdkZswSBM+qz5S8AiHtaodS1EXoZttB/RI2D
 d0qtSriUmVXZNFyU/jxEGBktYovuijtVbmkgn8V2MRDDnEsUa1FkdDCO8S6a6ufVCsv9wFgefnf
 lIE/1xWbzVjoYe2XelbteTGmGf3NkOeu6C2Ow3Tsq3HDQ==
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3453ad33d779fa15;
	Sat, 02 Jan 2027 12:12:52 +0000
X-Mizu-Trace-ID: 3453ad33d779fa15
X-Migadu-Flow: FLOW_OUT
From: Anton Bambura <jenneron@nura.eco>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org,
	~postmarketos/upstreaming@lists.sr.ht,
	Vivek Desai <aqemail@gmail.com>
Subject: [PATCH v2 0/2] input: adc-joystick: support IIO_CHAN_INFO_PROCESSED
Date: Sat,  2 Jan 2027 14:12:03 +0200
Message-ID: <20270102121205.101216-1-jenneron@nura.eco>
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

---
Changes in v2:
- new inkern helper that checks whether a channel advertises an
attribute
- moved the logic to probe function
- CC new people because of inkern.c changes

Anton Bambura (2):
  iio: inkern: add iio_channel_has_attribute
  input: adc-joystick: support IIO_CHAN_INFO_PROCESSED

 drivers/iio/inkern.c                  | 13 +++++++++++++
 drivers/input/joystick/adc-joystick.c | 17 +++++++++++++++--
 include/linux/iio/consumer.h          | 10 ++++++++++
 3 files changed, 38 insertions(+), 2 deletions(-)

-- 
2.56.1

