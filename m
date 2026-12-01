Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117647;
	b=A1SMiRpATmG5RZOUepzON4E94EiL+trZ8Dor+EdD4U/TV1v4GeX2E3ZV9Jrw+nMngrkg
	 M1taiHBpV5ofyBDR26yg+CH15Si/qbWDBDV17X8jBrAMgKNxJd+4mefDFGDy/dN726629
	 RzMI2IAvzHcAQrKJsRG7oU7pAhdSDuNm4sa2QJx/NQ8q+YdcibDwwjPpvcBEZVskTqP7W
	 38fL1vL9fneyoABP4Gs5TM3up/d9+uvo1Qa+XnnpxqqJLR7PwnnM63zBfIAhlvlt7RKK6
	 L7me0z+ajHPK6nYNw+vr8lon8zDS/QTMPMHWSAQTU+eGL+Jq2GjZRlASNCMXf7GgsyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117647;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=zWeTdTz0Drg/LU9V2CbDVlI3YK5upj0qW/jha4oUgXg=;
	b=dMjGxnHhJ4K0AvOfFDg0iJgErWyuue6hFKnhYvbjWYgluHFlTrpvedqciHteHDNAqJvB
	 NweL25jdCxCz0h4AGn9Lz1KyT3k1mfibi4tqQbBDm5xSta6/mlL//ThUSMOUKtS+by7dQ
	 QW+lW1qpkE0YIG1WLBMOlAYYDXv154XiCCQ3DvZhwD0NwaeKwjy2EdBcy68Viv1jE2IIJ
	 XjlAmeOvroml7VFltd4muEwx52RNlCtdwdk8RN4HBr++N0GMgDll5aIk5D1tKt8yT+dbT
	 zN2bfuosc0eWFhOpUzS52zr+JAK7SRuQfXlNkaTmNxaIWlBBoIAr0HCNNhZkmnx1wsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mO+Nh2Hf;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C15606A325
	for <linux-iio@vger.kernel.org>; Tue,  1 Dec 2026 09:34:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00C15606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mO+Nh2Hf
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 8D6141A186A;
	Tue,  1 Dec 2026 09:34:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6046C603CB;
	Tue,  1 Dec 2026 09:34:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2C83111EA0BC4;
	Tue, 01 Dec 2026 10:33:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796117640; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=zWeTdTz0Drg/LU9V2CbDVlI3YK5upj0qW/jha4oUgXg=;
	b=mO+Nh2Hf/r/35WaEQcBuV+28fg8RdstrK2zHbCgozGTx0iWXe4ADssfnS6z6T8QHp/6+pP
	IobDNdaKqH6gaC4xmoXHfmaZobZSJ3RtnIHyUE96yMKAMpIAn2Ep4ZQ/J7/F6zrWdF+kae
	91KD80SnHcHEbWvKc+ZufFpxCg64DPUkXMaEFBUsEZ8/8iWeQ6hYqrNJAVf2zDGwcbGqZb
	u5dplTnbWYLxjqflH7PAQyVu2ItTzptkFdsJI8Lj/EELI7ASfa8kYCIwFiYlUl0G4pWJn0
	4lm7+qIDxUUCqXmxMnZXs3vDxXQl72TLEBV5Usbs0ucXFazsR75ks7ZzrsHR7Q==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org,  David Lechner <dlechner@baylibre.com>,  Nuno
 =?utf-8?Q?S=C3=A1?= <nuno.sa@analog.com>,  Andy Shevchenko
 <andy@kernel.org>,
  linux-kernel@vger.kernel.org,  Jonathan Cameron
 <jonathan.cameron@oss.qualcomm.com>
Subject: Re: [PATCH] iio: adc: max1027: complete the EOC wait when using an
 external trigger
In-Reply-To: <20261129000907.64a444b8@jic23-hlaptop> (Jonathan Cameron's
	message of "Sun, 29 Nov 2026 00:09:07 +0000")
References: <20261115204551.2783884-1-jic23@kernel.org>
	<874idfn30h.fsf@bootlin.com> <20261122195249.13ee9686@jic23-hlaptop>
	<87mrr0ue10.fsf@bootlin.com> <20261129000907.64a444b8@jic23-hlaptop>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 01 Dec 2026 10:33:57 +0100
Message-ID: <87o6b51h16.fsf@bootlin.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3


>> > That is indeed more natural so done what you suggest and applied.
>> > We are fairly late in the cycle so I'm not going to rush this in.
>> >
>> > Applied to the testing branch of iio.git, so targeting next merge
>> > window.=20=20
>>=20
>> At -rc4? There is still a month before the merge window, for such a
>> small change located in a driver, I would not bother delaying it :-)
>
> I'm getting a bit more paranoid about this as some push back from
> Linus on large fix series.  + I think this is under the rather large
> tree I'm working on for some more significant refactors so this
> is making my own life easier too ;)

I din't got you right. fixes is indeed not the right branch (anymore)
due to the fixes flood; next is. Sorry, the confusion was on my side.

Cheers,
Miqu=C3=A8l
