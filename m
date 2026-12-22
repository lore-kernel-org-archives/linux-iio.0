Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797912721;
	b=HfTRXwv/n9VOy3jNl8M7zVuDtmrV+s6dZfgz+g05hYPsVR28GGARbkmJKKgkzDZVcRdm
	 CQvnpwDdeU9U1g1UH5er2pFqlq6ljuRYg1UToC1R1ymx0IkxeKGgRxIqtwTAOYnx/D6r0
	 b7ZoUjHJu4UP+MjYKDB/XbG+yRm7Rn3GzSCG3ZdFqIPf+4wEw03eqjEvl38eoCa8bgvfU
	 shFsiV5FPzni5GC515vXA1AX/WySazRaiwK1gTZzicVXPMMrVLxNQG6EwjIsiBSvZTFmA
	 Mm0rVLW2hNHEitbVNcxU8krw0iscBtjdCBGupoLakFwDo1wO75sU7KgUA4UIGJ8P1sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797912721;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:Date:From:To:Cc:Subject:X-OQ-MSGID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Te2JsvfOah/CCYWx3KY6AMuoAs5yYfMsRnFRXsTGHhA=;
	b=qN6KJv0rb3VEr/pBk6YBgn7AMsLbKlLjgy/nnYQY7x66OsksIYhc+HBRt3m+n40VRZjR
	 ZuqnXg4+C9oG28Kfhi7ykBD/FsA8KKnDHaJtsZ8XTEztnImUvWddvYdyqhQ+Hwkbmvp3y
	 XB/x5+biK9O/rOVUxGT/todfaAY52MIIsv3s9Bri9pRgLic7PAKZFzEANSri+fo22Qq4i
	 XiKZWTO44ttNtOdg0KI5jCAFK1jVK0zIVOzMqQZuurewm85oGkKQ4WcCh8doq8g58/mlV
	 Cco+BuFvUlA+YvdTKyKCLYqNV5imDDOpmrCThWJ+7Qixc2xKS+8ZcuzUXcJpRCWnDww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yosoro.hk;
	spf=none smtp.mailfrom=yosoro.hk;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=FQpUcCXQ;
	arc=none smtp.remote-ip=203.205.221.239
Received: from out203-205-221-239.mail.qq.com (out203-205-221-239.mail.qq.com [203.205.221.239])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D9B0606A6AA;
	Tue, 22 Dec 2026 04:11:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D9B0606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yosoro.hk
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=yosoro.hk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=FQpUcCXQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797912710; bh=Te2JsvfOah/CCYWx3KY6AMuoAs5yYfMsRnFRXsTGHhA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=FQpUcCXQIpdhRtTIDR9+8UcSm4Kf1sqWNS9eFsOsfim+1IoweKFl0k21LAinSR/r+
	 +VvTKwXaScdI9cp/K63pahcz3Z1b+CGw+QyqRlazqRtPyVvyfyIrSaZSiMrK3Tz0Bl
	 pHQbd6fXRqSmQVpJNRKSHSLTku0cW9Bh0YPwW8KM=
Received: from fedora ([122.191.224.171])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 2EF3C200; Tue, 22 Dec 2026 12:11:47 +0800
X-QQ-mid: xmsmtpt1797912707t2lcd5541
Message-ID: <tencent_7F16A95F00D7851E444C03872B9CA2648108@qq.com>
X-QQ-XMAILINFO: OATpkVjS499uS+y0BFaTUnCNaagV6wztcaHXJUxRRlLTUeWwBcp9h3e62590cE
	 VOe+4bjqh5KRjCUIxqwtVh2mLKlFpaTjfAf2MueU3cd2gVHEmJg9aJL0k2nob4E+9IU2PfXaMJXw
	 ufffBV2/E8+odgRbXA/ClGMTT26EiSlBPKuDu7AB/z/3irlp+V48NEHuonNpp38C8HsR87LKUTJn
	 UUljxnUWvteRrFOq71xkIuHkfNd7vPPmZVadDnTHVAF1Wbjva7HKylF6W5N/o6kEZOFlvqzNJvIn
	 vDFiFsnZNeEIZTb1DxPlhNsD6x03iI5x9KNB5W4VUfk7DW3EtWMNYrMjf718qvyx/7VZJzWcs3FM
	 Osj6PsEc53rx66dDecQpihg8YfrfPWcbzllB/EZI3YL39WWSag2/MqiTkbB5OReQKVBzDfTlVHh0
	 aYcs87ANNsispYX2lgQpB1uQo+bSZm6Q8/NcQ2WoKAi++FHafoFA1XKS0/dPPi8G5ZlNquWPULOu
	 6ToUr893Ke882oYa38tmxnaJ6zkIGjt3FZnK0D/CHMWxPLlWzqEr7f1TP1kk/71g/+8jCZ7lTrNC
	 /ufNrmFREsvgGV5mWLT9sp0Y4RLMor6pGyJhICY0HlnoU3NrbZ3j2FRKgP3y6LL56Nn6ZczQ65W3
	 t4q0eFgqztQnCm3jbR8DcUOfEpQOC8Dvg5c3ZqmDcorhoyBmUMZTenu/DJcDF6e6jxSSQ8JeyPBV
	 VqK3vW9ZzIKfegM3IACIbXbu8o8uTJJ7LvTR9kPUwHsTfY60wlPNxOm8EXQkmJ2Ma+gvRVFS1DpV
	 IHFWDvinFqfdOB1Mica+BFKwgi0rbvspV4aR02j4hn/m0IQLKJxfWoXs2prcWCrMZlWghlb9+vrh
	 tFSbUUUlTg9Z2TdeZtc0VTHxFL/T5+v7HN/qSjmEdEl/pWldLNLtkL7Iv3osWWsg0ZlrfcWnoFGb
	 PONKSMUlZuGeujXdb99EYWYV2PoYvIUJ/SwQ00bNNwfdjFBdNUBOQQENXMpLJO617C4trnEPN0ho
	 P4GcoQ7lPU9O/tERAAhtncQ+ea2vy92KaklnSgbEaArZd2x8cI5s46DFMtaLuc3/ns87hx6Ezws2
	 3T7tQK
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
Date: Tue, 22 Dec 2026 20:11:39 +0800
From: NanamiKite <nanami@yosoro.hk>
To: Conor Dooley <conor@kernel.org>
Cc: Joshua Crofts <crofts@kernel.org>, Krzysztof Kozlowski
 <krzk@kernel.org>, Jonathan Cameron <jic23@kernel.org>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Siratul
 Islam <siratul.islam@linux.dev>, Uwe =?UTF-8?B?S2xlaW5lLUvDtm5pZw==?=
 <u.kleine-koenig@baylibre.com>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: iio: imu: Add QST QMI8658C
X-OQ-MSGID: <20261222201139.7b14b6e2@fedora>
In-Reply-To: <20261221-umbilical-oboe-77f809496043@spud>
References: <20261221-arcane-termite-of-prestige-81caa6@quoll>
 <tencent_CE67A072AA2AC05CA13351F840EF0A802806@qq.com>
 <5f1fa5d5-f929-4825-a434-8aff0d90e2f6@kernel.org>
 <tencent_0710390C1CAF1C895E0462A5C2008015AE0A@qq.com>
 <f67e8ef4-0a97-4a36-a877-0885bb7c2beb@kernel.org>
 <tencent_2F206AAA1C8068A13B91C6C0D0CA97284606@qq.com>
 <df04ae86-f86e-4939-a9e0-41fd955c608f@kernel.org>
 <tencent_B1C0002485A14434034B2B1EA2CB819AA908@qq.com>
 <b933737b-8511-482c-ad7c-bf2fc2d3194c@kernel.org>
 <68863b28-1d39-4358-a05e-31bcfa631feb@kernel.org>
 <20261221-umbilical-oboe-77f809496043@spud>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 21 Dec 2026 19:07:49 +0000
Conor Dooley <conor@kernel.org> wrote:
> I'm not willing to ack patches submitted under online handles unless
> someone I think is credible has vouched for them.

Understood, I'will use my real name in v4.


