Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871813;
	b=Wm4joZbyit2ed345sYdDmeUasvRajQyKegTZ8awgZhwG9TNuHj27weC8FGrknilSzmfG
	 0g+4PH+94BwtSxS1EpaQHGdmPxHuXrl/d1PlPvdJ3o3sQR9noy1ccYniwpjmF6/OdGBcQ
	 zIHPqSL6mlOLvmG4k3XpYk1n/Mkvzb7kvch9+scdBrJZ0kxeCFcyd1an62gQSd5hJ32RS
	 7Q2YEk348McpqA9Xt3K21lSfR2ht9VZprcSApThMI0G75agOL18UqphI77cQjND1rcW7P
	 ODbLI0zmZlxh5nFf3vNCj7jJncYH9iIy7gWdXEgoUS4XNv+Uj8Jh3v238V+1wjUl/oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871813;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ssUwTmzEJXwpWlKGDCC4H0SwBL6NRytGLm3OZ3Z3MEQ=;
	b=n4t13XCn8/K701Cq7fYAhjkh7aHcgMNXgNQDqIOwMRB03+7XDU11atrBQ+5AGn94QPZN
	 3EWy0FTAOVSDWw7DHVW7ewVhe8nGEVDZxXLnpY1LHTF9u3x5XkhN+z8rOtHMlZxIi5BkF
	 v/0Uf9OKxiNn5kMsq4GYBrK1iDikhtRhQ+dh+vze+1Oqsh3SSJouSVSK9+AWsfqNtRzqX
	 TQ8YspidFjKQvHjWiZFxvn5VPa+NJbLw7RGaMmeRJuWwLAeCzANTsCFEp/e3Tlb1K2+tq
	 3vsSVt2J7yBrtdm7/YE+Hek2mNteM4LAWbocHheam4YaySd9StpR1oBH1I/BwvTUHWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="C3JRyM/t";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66927606A31A;
	Mon, 21 Dec 2026 16:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C3JRyM/t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 724951F000D9;
	Mon, 21 Dec 2026 16:50:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797871813;
	bh=ssUwTmzEJXwpWlKGDCC4H0SwBL6NRytGLm3OZ3Z3MEQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=C3JRyM/tCZde83XuZLezGRQRL1f6tS6Crc1jOFkTIyz+FlBYvZO9VmvHmVmlysVA2
	 2rXY4grHGZ7FKEI2K0bIBAxA1auDbIz2wQpiRLqbXs6/YapYg5vVnGUyjLThI5rPqZ
	 zBPau82ur6LMtb7f6UeaLNimCw6/QnM+iIW7GGEhCRRq2j/9oi1sHQO91WbsAM26jf
	 jJrEbrAH/NEspv0e7yWEvkYM2nutbdCq3LjHMQNIHxkxddedpFIKwbCzu4X/sRKYtU
	 OQMyE84CbfyclzsS9+f+Gc7HUM++1t608DA7u9yHH7p+Irc0b/pZPlgeT7IWhIm1ld
	 RgPdilJ46KpAQ==
Message-ID: <68863b28-1d39-4358-a05e-31bcfa631feb@kernel.org>
Date: Mon, 21 Dec 2026 17:50:07 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v3 1/2] dt-bindings: iio: imu: Add QST QMI8658C
To: Krzysztof Kozlowski <krzk@kernel.org>, NanamiKite <nanami@yosoro.hk>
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
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <b933737b-8511-482c-ad7c-bf2fc2d3194c@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 21-Dec-26 15:19, Krzysztof Kozlowski wrote:
> On 21/12/2026 13:00, NanamiKite wrote:
>> On Mon, 21 Dec 2026 12:38:44 +0100
>> Krzysztof Kozlowski <krzk@kernel.org> wrote:
>> 
>>> It is a completely standard requirement, mentioned on the lists many
>>> times already, one of the easier ways to fulfill the known identity.
>> 
>> As an alternative to a keyring signature, my public record under this
>> handle and email is on GitHub (https://github.com/NanamiKite), with
>> public projects and upstream contributions to Hamlib, libwacom, and
>> the kernel.
> 
> This does not solve any "known" aspect of identity (or rather
> "unknown"), at least to me.
> 
>> 
>> Does this suffice, or what non-PGP alternative would you accept?
> 
> Whatever makes the identity known to someone from the community. PGP is
> the easiest thus I proposed that one, but people also meet and verify
> others identity that way.
AFAIK this is probably the first time I'm seeing someone request a PGP key
from someone with a "known identity" instead of a legal name in the SOB (then again
I haven't been around a long time). There were a few patches in IIO that were
applied only after a Google search of the user's name and their name popped up
in other projects, github repos etc.

If NanamiKite already has commits merged/queued for mainline, I think this point
is moot?

-- 
Kind regards,
Joshua Crofts

