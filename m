Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839954;
	b=ZmV4OIadhBjT1GCplpPcvsmfLwq/FbkineQYZ29A9CVePNfEa6OFqSZZTHZI70Yp1X8C
	 Mr+XoYNIWjtnqDCgQ5cWw7zjBs44O+I4HwDQd4wS7CVo1NgWACJivvLgsYAOnKRu8Q403
	 lbUg0bnQlmCAHGy5nASmV6kt9Y8yp5ENP3gJbZH9/V764/8YqyyNdstLbYU/nN0LsuFe6
	 WFCOAAjfwBuHDQkNk9/etQdRlddUbuFv8L66HhCmvEJMsKQd9M+9tIfEImW2HYlGHDee9
	 KUya2LsWGuqaC7XOgwvsTKuE+nBxmnrKvdvmwoDZRtGUjvXy2fmi+2+UhEcf3UxAuNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839954;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7bKoQjGX7tWm8O7FYL/skpoQ4mAUZZDJJniyNumN90o=;
	b=Z3/7JEtdhu9oVTBU/AdVEIvjMRctbX7Hb+uZRGa1s1xW7+Wy4adpZA51iaKp+8PWfx1e
	 IxO3BanuU0z5i4XIdPzOAMiTLZSQ/180RPhbWTinAhRTBLPrLsNHh88yZGg0juCdCJAPO
	 S8P5uPXzNHNAcG5QZynxwtXBlPyxdOC0WV7CuoHlO6ez2ObZ2C9GmKjq/n219NTSnPWPN
	 hvOoWFRRkiPXeJi7SPpndX1toKADo9pRPzES6wmnhze+D//sXojNrraolbRrN/7b5UI/2
	 FyXMzEb/qe5ACHIPRaTZgH0mNDxcQTr95IsowadSTBvpvKOdn0PhxP4f/A8jzdFrJdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QL556bn+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C9B5606A31A;
	Mon, 21 Dec 2026 07:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QL556bn+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B2E91F000D9;
	Mon, 21 Dec 2026 07:59:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839953;
	bh=7bKoQjGX7tWm8O7FYL/skpoQ4mAUZZDJJniyNumN90o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QL556bn+00UGjnujHdP4zKh8WyXVXqurGZnxwHaXQhmMU4cuiOV1M1whFJnGZhmww
	 VTxMns+mKt9NPDfDnE7l0phvODUTJcxRS9i0E2blgDFtTCPp+P3nr4KergBpo9rPQ2
	 i6xKg92S5qz65jqLIE87WT7f6R3MrBgkuqCm+9v8ShmzoZzs6dW27OTJZkdKeBk7kv
	 1tMH1WOP1krHhsyGaKT96ovhmwr/HfOy21N6JaUgvQkTCHrOkIRWP0YU4P+DlnR5bF
	 a/uUXA/cCCxSitRigfY06QRIEUVP3TaXeBqspWCDqupz00Tu3hv/J+EiQ4RYyn27kM
	 SKbc7I4HyjbCQ==
Date: Mon, 21 Dec 2026 08:59:10 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: NanamiKite <nanami@yosoro.hk>
Cc: Conor Dooley <conor@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Siratul Islam <siratul.islam@linux.dev>, Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: iio: imu: Add QST QMI8658C
Message-ID: <20261221-arcane-termite-of-prestige-81caa6@quoll>
References: <20261218-qmi8658-v2-v3-0-9fa5c570c5ac@yosoro.hk>
 <20261218-qmi8658-v2-v3-1-9fa5c570c5ac@yosoro.hk>
 <20261218-balcony-preachy-ce9fa28677f5@spud>
 <tencent_43005F8584444803672B71A2A381CCA95508@qq.com>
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
Content-Disposition: inline
In-Reply-To: <tencent_43005F8584444803672B71A2A381CCA95508@qq.com>

On Mon, Dec 21, 2026 at 12:46:44PM +0800, NanamiKite wrote:
> Hi Conor,
> 
> On Fri, 18 Dec 2026 18:29:23 +0000, Conor Dooley wrote:
> > > Signed-off-by: NanamiKite <nanami@yosoro.hk>
> >
> > Is this your name?
> > The patch seems fine otherwise..
> 
> Yes, that's the name I go by for my kernel contributions.

That was not the question. The question was about your name. We do not
take anonyomus contributions.

Best regards,
Krzysztof

