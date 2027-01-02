Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798906043;
	b=gclFw27xGOiAnDx1qrFOyYLd7/yBTNn41VxxPO5yWFMJWa+tRFimXuIxuQo3YuZBvYOz
	 YLE20ne+7/XfZ2G0mNj4gNiCXzPxAvsXemVrZJFs0d+lHc00cfo2goQw21bh9/Tl5UfwG
	 K6bvN9w1oqrbNWmLbZy+fgtwpDw3SnY45fbLc0xCAYtcgY/2/4ey2TohMMI041SMtvQr2
	 SHtOz38nGUAtd1ixwItcSN0sBeSMB56eJsgZtQ0KzB8aSE+4OyctTrA94qeT4i5+0gD+2
	 Gg9/kasg+hciqEbPzFe6KNRBf8GGbow9F+/+cHh1A2ZShY/uDjJgXh+Xj1d9zrIpyLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798906043;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:X-Mailer:References:
	 In-Reply-To;
	bh=E2g2572R6bOOSntYtKxAhcfSjTno+dHMA+zhOptl9vw=;
	b=iebn+O9NUahRQCbvHt5iwPIKSHZnVzfDqMKRCBPGMpR39Gcn+DmUnyLxNN1sJfX0KkWN
	 Gl1UxulwjkTMJ//19DUfn6oP7ikDoyyDv8xg/7oHtXSc5PDwHO/OrRfvZaLLQjrStTG1e
	 Ar2yFvKrqDOvVopabC0zjEN9izUgYjIAd4eGdf94NysnTlrKyB3c2CoK/TKkIsLsEiwca
	 avEf18Ov+rvYkOP8wUeJ+e+fPYp/Xd6vgAt4x/bLJxC6bOjUP7CMB6sxYAHGsrgoB8823
	 ODIy8eUdB5Bv0pov7wRci7piJTpNYwt5SidAtqsf8X3OoXYIsZJgDlhcy1MBhT8kqSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail2 header.b=2YjHfqJs;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=S3uOT+YE;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B14C5606A31F
	for <linux-iio@vger.kernel.org>; Sat,  2 Jan 2027 16:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B14C5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail2 header.b=2YjHfqJs;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=S3uOT+YE
DKIM-Signature: a=rsa-sha256; b=2YjHfqJs4HgbjCRR6cbgs44DrDM1XkZ5qc3ws7WAAf0D+xs1goMiZj7SGX+qm1OeEGMs8a4nOI6tMlHpL/GY9LAvhIDKkPc6SHwr0Z5uZyLOwCxE5SO3Z8LoR1KZVHf/QeQgnkzq27NyXKB+h13RKfKQO77A/7KLMlFw+irPkNw/XX+hmloAZRcP9ES8mwjqgcYgsW8mTa+hZs49K1mTqu3ljHxM2gjPy+OxXWbZF5BGlWU7g2ez1FiEvZ8nwtGc5Umt6sCMvRarxkewfLjrRguD2/VUxpS1LQNzRbY5P4Y2KcUjbJosLuUnLBrS2I5O4eqvwZEO3AaFSOg3XwpTCA==; s=purelymail2; c=relaxed/simple; d=jakkapong.dev; v=1; bh=a48lEjRKLLEPMfYGNnVN1vLQ4gbIodAsEZO2ylegDJg=; h=Received:Date:Message-Id:Subject:From:To;
DKIM-Signature: a=rsa-sha256; b=S3uOT+YEN+9JFGuhOV5O9t5/iOqxIwSYiSKXXWH9aqS3ojeLBX6DxnPzpRQ385rx8mqwZDIO2W+TiAW0zAPMsqpA20CGNJ0wX8Bt+UoQtmeg9fts+daeVS6gr1JdtOGbWb+wdpVBcbJ4K92nMRquY6xZGH2MmgcUVQSBMxZN/qJ1fvQHvFGrb3iFLh9PvxvqNCd5phelh+Se+1Py7RHXl9s4rXW5Omo8G1WRiEKF+VAWqRIbhkj1ocbdfkWB7+2brdZ72YWDX+W8EoA2AhGsL14TFL8aJyl7WBnLWsA46eup4BW8LTCrxfP8XOCtnoub4m/k7HsP8m7o6/trVPhSnQ==; s=purelymail2; c=relaxed/simple; d=purelymail.com; v=1; bh=a48lEjRKLLEPMfYGNnVN1vLQ4gbIodAsEZO2ylegDJg=; h=Feedback-ID:Received:Date:Message-Id:Subject:From:To;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: linux-iio@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 115590746;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sat, 02 Jan 2027 16:06:53 +0000 (UTC)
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
Date: Sat, 02 Jan 2027 23:06:47 +0700
Message-Id: <DO0QYJATQ6NK.9ZEVLB8HJR9P@jakkapong.dev>
Subject: Re: [PATCH v2 2/2] iio: magnetometer: Add Bosch BMM350 driver
From: "Jakkapong Saksrisuwan" <me@jakkapong.dev>
To: "Jonathan Cameron" <jic23@kernel.org>, "Jakkapong Saksrisuwan"
 <me@jakkapong.dev>
Cc: "David Lechner" <dlechner@baylibre.com>, =?utf-8?q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, "Andy Shevchenko" <andy@kernel.org>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, <linux-iio@vger.kernel.org>,
 <devicetree@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261230095035.33492-1-me@jakkapong.dev>
 <20261230095035.33492-3-me@jakkapong.dev>
 <20261231141759.7107423c@jic23-hlaptop>
In-Reply-To: <20261231141759.7107423c@jic23-hlaptop>

On Thu Dec 31, 2026 at 9:17 PM +07, Jonathan Cameron wrote:
> On Wed, 30 Dec 2026 16:50:35 +0700
> Jakkapong Saksrisuwan <me@jakkapong.dev> wrote:
>
>> Add a driver for the Bosch BMM350 three-axis magnetometer on I2C.
>>=20
>> I2C reads of this chip return two dummy bytes before the data, so the
>> registers are accessed through regmap with a small custom bus.
>>=20
>> The factory calibration is read from the OTP at probe and applied with t=
he
>> same fixed-point arithmetic as the Bosch SensorAPI v1.10.0. Neither the =
OTP
>> layout nor the arithmetic is in the datasheet, hence the dual
>> GPL-2.0-only OR BSD-3-Clause license and the Bosch copyright.
>>=20
>> This first version supports direct reads of the X, Y and Z axes at a fix=
ed
>> 100 Hz output data rate with two-sample averaging.
>>=20
>> Datasheet: https://www.bosch-sensortec.com/media/boschsensortec/download=
s/datasheets/bst-bmm350-ds001.pdf
>> Signed-off-by: Jakkapong Saksrisuwan <me@jakkapong.dev>
>
> Just one question.  Why did you choose not to provide a temperature chann=
el?
> That can be useful data for checking calibration code etc is working as e=
xpected.
>
An oversight on my part. Can add one now that the rest is up to
standard.

> Other than that, only thing I know of that is oustanding is the question =
sashiko
> raised about a commit register for ODR and averaging parameters.
>
Can add normal mode configuration now, if the rest look ok. It's where
the commit register is needed; to do "live" reconfiguration.
On my todo list for v3: add access to temp, normal mode config for ODR
frequency and sampling rate, non-blocking ID check with message on error.=
=20
I'll wait a bit if there's more comments coming in.=20


--=20
Best regards,
Jakkapong Saksrisuwan

