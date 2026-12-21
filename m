Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846279;
	b=IsOSFeTviWIPSbQztTbpBiZOdEj4H+gWdxgbfq9F+7PnL0wuKwNKzKMnIvd9qejZzqv7
	 5ClbNnJpRvxT6CQqV5sO6VhwLFX0XCkC9G7QGmx1WFOc3IVqQJyQCQig6FUTqZKt1JOme
	 dZEERVdASQ/nQzLA4ZkN40BsvwYFS1imNlBycEZEA4YE6x6/uWS+tQOJaOlc9xlDk4hqx
	 RIZpa5b5PMiux9d8Q/5WKnV66TPiP67Ng0ppeMR8M4OL/IaKtLq24Gtlq2hKJkutj4kMF
	 g4jpUdx6nQX87B7YR0bTfHrIwH8hEmomRueo9+ZYdfj9NVPk0hO0rU0XGZo4Umz0LgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846279;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=j0sdk6csnjH+ybzCx/S4ZYU/iQOijuhtn6znIV27rOo=;
	b=askvJqpbA5g1US1VjQpWGfbD+Pr1d6frbe1yBHVsXNOqPXEUvpDkLMspyEDliDznYQsd
	 gKBPuVFegA2S2bI1gfZ5dE6GM6oXD3MxrQw3jP4nVetqmswhTJCbcifObGVZuSk85yU0W
	 1U6hnkxZ+qK/sJF9TNd2r/GvQlh8733MJDpcsDsYSS9nE1Cdr3n5DOCdhSgPS6EKzUAn0
	 PH8fYAEPFbp1hpFf1ohNr0YBMNyTv8xc+BrhDCI/ts+J6TtZtgr1p1+iIesnfYOohTC17
	 22rmmnYyw7yuYK6HaeHE7In9cQmDH6hREknQUn3jvBiRh/wMDmSLZkmUzEvCZ6AiW7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Fq6g8H/n";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94932606A31A;
	Mon, 21 Dec 2026 09:44:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fq6g8H/n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B53C91F000D9;
	Mon, 21 Dec 2026 09:44:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797846279;
	bh=j0sdk6csnjH+ybzCx/S4ZYU/iQOijuhtn6znIV27rOo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Fq6g8H/nrJPx6oHiteMWwnIDfGCtw880KjSvLcUMFPJYhtw7UTgcKBka9TsEdS+L+
	 a9bGnSU7FqP88JRRPNgXB2TYdVaKcvZ/A8J2eiJtcJ+WSlT2DhXj7UswjD90uvFnu4
	 6oLZ3Lk6WhYYYUSTTXaq21VZJuYQl5LQhjYrfJU/qn/lunWOt51BhsNq+mYd1ilreO
	 4RMhvxpV1cJCLevMTIprlTUlSE6TsFKRhV4ZJlqm2VWUaUKUfCp7FfP7Kglv10p4qz
	 crAeHn40I0rwr2gc0O61ozhzKdwjMMerdD69OhyR4zYojZTTSW6GJAjFkMMSNpHZw+
	 sE11lheFZlO9w==
Message-ID: <5f1fa5d5-f929-4825-a434-8aff0d90e2f6@kernel.org>
Date: Mon, 21 Dec 2026 10:44:33 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/2] dt-bindings: iio: imu: Add QST QMI8658C
To: NanamiKite <nanami@yosoro.hk>
Cc: Conor Dooley <conor@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Siratul Islam <siratul.islam@linux.dev>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261218-qmi8658-v2-v3-0-9fa5c570c5ac@yosoro.hk>
 <20261218-qmi8658-v2-v3-1-9fa5c570c5ac@yosoro.hk>
 <20261218-balcony-preachy-ce9fa28677f5@spud>
 <tencent_43005F8584444803672B71A2A381CCA95508@qq.com>
 <20261221-arcane-termite-of-prestige-81caa6@quoll>
 <tencent_CE67A072AA2AC05CA13351F840EF0A802806@qq.com>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <tencent_CE67A072AA2AC05CA13351F840EF0A802806@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 21/12/2026 09:09, NanamiKite wrote:
> On Mon, Dec 21, 2026 at 08:59:10AM +0100, Krzysztof Kozlowski wrote:
>> On Mon, Dec 21, 2026 at 12:46:44PM +0800, NanamiKite wrote:
>>> Hi Conor,
>>>
>>> On Fri, 18 Dec 2026 18:29:23 +0000, Conor Dooley wrote:
>>>>> Signed-off-by: NanamiKite <nanami@yosoro.hk>
>>>>
>>>> Is this your name?
>>>> The patch seems fine otherwise..
>>>
>>> Yes, that's the name I go by for my kernel contributions.
>>
>> That was not the question. The question was about your name. We do not
>> take anonyomus contributions.
> 
> I meant for that to be my name=E2=80=94why did you think I was submitting t=
> his
> anonymously? Please accept my sincere apologies for any
> misunderstanding.
> 

Your message clearly suggests that it was some identity to be used, not
full name. Google seems to support that.

Best regards,
Krzysztof
