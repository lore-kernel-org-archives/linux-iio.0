Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872785;
	b=hiFgOHQ7vDgvmtd5xH3mYgtctV/Wkx8rktDwxZZtTNzf0Yf0kHT604rX4BQFAFT6So3J
	 gmUYcCma8qzoUyVKNKrnFvwiLUC50SO6ocTbkjYkSwqtjZ1SscyJEia6fIYYyie3LyKhj
	 6TkQITCBnSZdDrQTbpnzcOfQ7IHZMNzFAaIytH/O53Ckc9wBs7P/YxnzELJNwJi7D5QAS
	 Bpv7j3g0RXzAF4VvXM9j5gEHsT/PwObh17m99mVv+9bRG6SNmujj1N5W8xi5xn8enY3AO
	 jtrta35QrzAMWO/9Y8cp4IuARV/ruLQnHKtDFl0feiX2AIeEz+lz2dgFgMWY3uN3+kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872785;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=xm0vXwkd7JnJkWQP+xXYFDLj2jSornqESFDFZfvMGqg=;
	b=TFJ9HOfgpJ6IVANIaPvAR+81TYaysNLgiX4t+FrN+WjrVqGTNmV3NPXvD8M/IklyEEO/
	 y2rAjDhA17iGI55/TtMWaMWdlPx/HAt8/fs57HQ8XaRqSa+aFqDnjHKKxMb4y4uxaPwZw
	 RJdNjLH7wx7V7DeR9YJSFnjMVMEOhs2lgX09TqCy4qMBcbX5e82hPSLKMZf/cVNnxtVAk
	 M5DTsW7PClWFs7OSqr9VfgEFg1UIJ5Cjt6yBO7XyR6E6XqnZ/qwIZBWd1wWX6XP4vnZXR
	 CpFKv50bmuUjbY6A9G7Wq/pmbMkK9YI1vCB2YNEk68IMzjvhZQ1KvCnPrpc4QeLYkFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fz6LvI97;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8283606A31A;
	Mon, 21 Dec 2026 17:06:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fz6LvI97
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF4EB1F000D9;
	Mon, 21 Dec 2026 17:06:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797872785;
	bh=xm0vXwkd7JnJkWQP+xXYFDLj2jSornqESFDFZfvMGqg=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=fz6LvI97NCuFX8Vx7HtTZfWjxd23aSdAesnyid7kcJF/4OM19yd5LgTUYty64U27m
	 M0ihvEMmXDKFIEZSXUK9VRq8vmyCtjE4S41dr7nNDuocIH4RACQSkQzPKViyFyZxqc
	 3/fDL04SVu4DBv1wCv6CM/Il4NrBya1SRNQhU94cOGSPO1q9mRsvnx07ma0ywPgbif
	 DFmII5ll+5aRGaw9VGQ6ml2NPTivwsP9xVSdljsPvlb9v7lBxPeahemqFM7VsXC3Pg
	 ud/MCNG7gvcJY8nK23jUlzCfT0Uj/rS+0bmIr4eUxQGzhoqGVcIlRKFl8/VhvuMIgz
	 ZI8Ro1Bv8KdaA==
Message-ID: <9004beda-5641-467c-bb15-09fb575d83fb@kernel.org>
Date: Mon, 21 Dec 2026 18:06:20 +0100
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
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Joshua Crofts <crofts@kernel.org>, NanamiKite <nanami@yosoro.hk>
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
 <5f1fa5d5-f929-4825-a434-8aff0d90e2f6@kernel.org>
 <tencent_0710390C1CAF1C895E0462A5C2008015AE0A@qq.com>
 <f67e8ef4-0a97-4a36-a877-0885bb7c2beb@kernel.org>
 <tencent_2F206AAA1C8068A13B91C6C0D0CA97284606@qq.com>
 <df04ae86-f86e-4939-a9e0-41fd955c608f@kernel.org>
 <tencent_B1C0002485A14434034B2B1EA2CB819AA908@qq.com>
 <b933737b-8511-482c-ad7c-bf2fc2d3194c@kernel.org>
 <68863b28-1d39-4358-a05e-31bcfa631feb@kernel.org>
 <4f85a9c4-8ee9-4253-b37f-cbd24ea16d7a@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <4f85a9c4-8ee9-4253-b37f-cbd24ea16d7a@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 21/12/2026 18:05, Krzysztof Kozlowski wrote:
> On 21/12/2026 17:50, Joshua Crofts wrote:
>> On 21-Dec-26 15:19, Krzysztof Kozlowski wrote:
>>> On 21/12/2026 13:00, NanamiKite wrote:
>>>> On Mon, 21 Dec 2026 12:38:44 +0100
>>>> Krzysztof Kozlowski <krzk@kernel.org> wrote:
>>>>
>>>>> It is a completely standard requirement, mentioned on the lists many
>>>>> times already, one of the easier ways to fulfill the known identity.
>>>>
>>>> As an alternative to a keyring signature, my public record under this
>>>> handle and email is on GitHub (https://github.com/NanamiKite), with
>>>> public projects and upstream contributions to Hamlib, libwacom, and
>>>> the kernel.
>>>
>>> This does not solve any "known" aspect of identity (or rather
>>> "unknown"), at least to me.
>>>
>>>>
>>>> Does this suffice, or what non-PGP alternative would you accept?
>>>
>>> Whatever makes the identity known to someone from the community. PGP is
>>> the easiest thus I proposed that one, but people also meet and verify
>>> others identity that way.
>> AFAIK this is probably the first time I'm seeing someone request a PGP key
> 
> Then go read archives for responses from people for pseudonymous patches...
> 
>> from someone with a "known identity" instead of a legal name in the SOB (then again
>> I haven't been around a long time). There were a few patches in IIO that were
>> applied only after a Google search of the user's name and their name popped up
>> in other projects, github repos etc.
>>
>> If NanamiKite already has commits merged/queued for mainline, I think this point
>> is moot?
> 
> Absolutely not, since there is only one commit and previous person just
> did not ask the question for example.


Not even mentioning that I already said that THERE ARE NO such commits.

Best regards,
Krzysztof
