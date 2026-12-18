Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593537;
	b=tigZeM0qVX8NnL62XSEK/knGajJD9qXJo2Ipbj6kqK04PUEkGLC4GGrcb9VsS9P5vJHP
	 5owFNrqVBtAD4KSUd/7hIojYpeHjsppQbe/sY6CXytqNbsrlm83aTObS1wYJhov+8ZaPy
	 u105PhxGxqA2Q6osw1Papw9Q6yXroh9ZLN0oCDq9oDM091jafGmbxhhrEiv4j1rHlKWdV
	 jIsnnK4nsqGU+QCVzO29q7SM/nBadIefwFV4kttc/MjTAvhd0ICyFd3jCJ+mmHRCzQjU4
	 3hJWjm5nB13X7RgLGfjLxQygGrxafEvjqXKX54dRRE/7xKNNOny5E96bRYnheVE50kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593537;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=OPKQMJf0WUgXPtzex/yOl+K7gX1GyLlXfb3GqsEdPmY=;
	b=hPrKOyWLCsDDlb1cL4n9mz9wBIEOjq4DhZ80MBJo7YF+b83Na7shEdJ9L09yrVOj3oAH
	 Fzk6K2QKAwiXdhw3D7NGvKB7GrZ/QO90igQ8m6xg7mCqjcXYgfdyGttInuZVz50RLgIU6
	 LAuug0xMDFQAOuybrvEf6kaYnvJOpQ80CvImuyeN2OJhRSOJXthN1aQZdjYEDKSCo9UxM
	 ATL7wyeLFk2fFq4DlMEM4bauUTccK0lRvpHfWE0yj8BCIN73npIHOn0c9i8HtC3qqR9eM
	 1uuxp/Io/x2jbqahNVy8+VU0CKEB2mAgZOju01zC8jKYvg4kWEyU9tpoHxzYbOcadXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="jcqbxg+/";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 468B9606A32D
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 11:32:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 468B9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jcqbxg+/
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id B45FA4E41A20
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 11:32:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8980E6054E;
	Fri, 18 Dec 2026 11:32:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 492CD103C11C9;
	Fri, 18 Dec 2026 12:32:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797593533; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=OPKQMJf0WUgXPtzex/yOl+K7gX1GyLlXfb3GqsEdPmY=;
	b=jcqbxg+/0XhZ/jjZFece4YhJNxh2E/k9bxaZZ4A3IZqqNz+qDyqk00CDXIVYqT/VSRwviL
	PcMMWHQrAs+sNTd4phs032sjnwkusbbg9Nwr8A8JnJL1YvWavmba6IdLlDXsJjpjLDzYXZ
	L9UDSKHj3emAUckkfB2pzs6AxEwrfFheelwiZWyfErbVUjFQImBE4n7klgmXTrVys6zlAg
	Nno2Kmc9gJh2skvPo2QIj9LBUTdELOIIMAUF6gjv+lTwGH2ZCiQAlvOo94PpVTDJ9wi9W+
	LuOPJnHJZfZgmxw24I72ptkMF7qlLzCT/VqaoXEUZ0qsTBg9B9lbQDTUxPekYA==
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 12:32:07 +0100
Message-Id: <DNNTQ23P1UYV.2JFRT8JHZP3VV@bootlin.com>
Cc: "Jonathan Cameron" <jic23@kernel.org>, "David Lechner"
 <dlechner@baylibre.com>, =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 "Andy Shevchenko" <andy@kernel.org>, <linux-iio@vger.kernel.org>, "Thomas
 Petazzoni" <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH] iio: adc: twl4030-madc: use devm_regulator_get_enable()
From: "Paul Louvel" <paul.louvel@bootlin.com>
To: "Siratul Islam" <siratul.islam@linux.dev>, "Paul Louvel"
 <paul.louvel@bootlin.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261218-iio-twl4030-madc-regulator-v1-1-22315247ece0@bootlin.com> <179759201082.18241.9148615723385668735.b4-review@b4>
In-Reply-To: <179759201082.18241.9148615723385668735.b4-review@b4>
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On Fri Dec 18, 2026 at 12:06 PM CET, Siratul Islam wrote:
>> The 3v1 bias regulator only needs to stay enabled for the device
>> lifetime and its handle is not used after probe. Use
>> devm_regulator_get_enable() instead of manually getting, enabling and
>> disabling the supply in the probe and remove paths.
>>=20
>> Signed-off-by: Paul Louvel <paul.louvel@bootlin.com>
> This could have been part of the series you sent converting those other
> three drivers.

Yes I know, my mistake.

Thanks,
--=20
Paul Louvel, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

