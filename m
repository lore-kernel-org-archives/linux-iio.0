Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479707;
	b=u6+agVz59vIrTIelMwc7xyJt7EX0ckiJhkB4FVW+6vBWl5ATcjzwcuhFBBVcq/97jPQP
	 a+73lMWmsvgZw/98M1UImRoEV37dck20lGsNU2vfbL9k9CcyeyFiG1Zm481JWPI+L0via
	 aC8jyqhF+AEjJ+6oFFUt2fbPKp7xS6548eiGnd/C+lcfBCf9jSxgysnWXajG4vDmW/MIY
	 xY7G1YgMO3G8oaKNsjBFw8nbQa+Ay96+JbQ+i0RaVVhSv/oPa+kOYOTIhdHd+Um89obMy
	 vM2zVisk4VpU1zCretg+VbFo/k8+SGhVhlh89tJBXClbwceHz7feUg7tr8ylZJG81Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479707;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=W4MDVc6KI5MEhwJybRAxnjU7zsqzLHZ4lU79efPTflw=;
	b=hXlwoJ3zNQN9zS2tq4GRZVyDaLlW9F6aNRmdEbrih9WOMjZSjiVp4PBcuWzg8t5RfzYb
	 mn3mfKNlYOth3K62mlU1W8QdU5XN4mE0IJOcepQo/zFSj55GjMADGaYSh0+zeP3Gyaama
	 qx9V++5EZk2xiSejouEGflJzrGfH1YArS5kCsJtbCulRHf9NTzbsrI5RUnn7xX+Y0LH4y
	 DQ+KUKIVEb6Vscc9wqAK6gpVG4ke8FYByJWYQShNaInX1ravVSUMqAFqzh9IexeBpILdK
	 wgBUpjaScUdBE5ExBaW9/HKtlXlrNAT3l0M1bwsvxkvV3xKdp7Bq5cTZjbvpdxJn5uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nRXLFiri;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72513606A335;
	Mon, 28 Dec 2026 17:41:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nRXLFiri
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2A6F1F000D9;
	Mon, 28 Dec 2026 17:41:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798479707;
	bh=W4MDVc6KI5MEhwJybRAxnjU7zsqzLHZ4lU79efPTflw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=nRXLFiriM1UK44TNQkVjKkH9Zqg0Xd+WJek2DwvxsdV9eA9oZSQVhFAJAa88FpHHM
	 Kp/QwEMWHlVNmuqdjaSwuLICGEF6VKhJiKvvqi5Es6al6di1cCtB4YrQc4Pzu3nbJY
	 HfdO2OJi9nnzz8fpR4zZZ6npqNx/NbKrIzPwGJRGy9l50St32Q2lJQ5OhxXOmX5o6H
	 J1iqKbjVp124nlTaDrc7sS5vpeCBZXAUGq/If1V5B4WK3nX0++E/WYZvUdPd8x5XtF
	 RzaRE4v7VKvu5VtNc8I2cvQlL5KoI/fW4ZmS5ruK9CP2xrMRnw11sSSHXm1sLTZhLK
	 +kPkA8ZbHMXDA==
Date: Mon, 28 Dec 2026 17:41:41 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Luciano Nery <luciano@lucianonery.dev>
Cc: "Vidhu Sarwal" <vidhu.linux@gmail.com>, "ariana.lazar"
 <ariana.lazar@microchip.com>, "dlechner" <dlechner@baylibre.com>, "nuno.sa"
 <nuno.sa@analog.com>, "andy" <andy@kernel.org>, "linux-iio"
 <linux-iio@vger.kernel.org>, "linux-kernel" <linux-kernel@vger.kernel.org>,
 "stable" <stable@vger.kernel.org>
Subject: Re: [PATCH] iio: dac: mcp47feb02: fix powerdown state read back at
 probe
Message-ID: <20261228174141.3796481d@jic23-hlaptop>
In-Reply-To: <1a2a8a67701.7bf7fd98198162.1832102079193701286@lucianonery.dev>
References: <20261224102630.1988169-1-luciano@lucianonery.dev>
	<CAFqz8L+RjSX32Qa2wGVqmBAiuSv8MG8Y1APD_1KSTKQWOE+xQA@mail.gmail.com>
	<1a2a8a67701.7bf7fd98198162.1832102079193701286@lucianonery.dev>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Thu, 24 Dec 2026 16:23:31 +0100
Luciano Nery <luciano@lucianonery.dev> wrote:

> hi Vidhu,
> 
> > Can this also happen on a first probe, if a power down state was stored
> > to the EEPROM?  
> 
> yes, store_eeprom also saves the power-down register, and the datasheet
> (DS20005375A, section 4.1.1) says that the nonvolatile configuration bits
> are latched into the volatile ones at power-on. probe then reads 1 for a
> channel stored with 1 kOhm to ground, and without the patch it reports
> powerdown as 0.
> 
> i only tested the rebind case, with i2c-stub, so this is from reading the
> code and the datasheet. The fix is the same for both cases. i can add this
> to the commit message if a v2 is needed.
Please send a v2 with that additional info in the commit message.

Thanks,

Jonathan

> 
> thanks for looking at it,
> Luciano
> 
> 

