Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798735191;
	b=BZBVr1yiBYzeTVO/80xnlmgD70w2Cu2GMVTxVl4EYquy/m7LTh3zUu43lSsuPytfI1Zt
	 IxbaQTAvE5pJvmqtWg8fd7Vim8Jkzohf2liLIMyCdBYsB1RIn4pOJwhVyfilyIqaiJ4pZ
	 yC+c1a3XT5lpICEdviqijz3AsN2myo2O7dxTieTBof/f/cazY7j7pV3IRHSk0+VQEisgQ
	 T1ZSvLiz3qXo7lQebVXglQMvWboUbpmsmaMiCsWOsQHoTF7exeXPe7EeH7xhW9bXgHoAR
	 UR4BSAAm33hqq1RJ5TpXKt9hV95mNkDWDeZUgtpgvn3mdnMtxHWFVBrFC3bdd47k6wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798735191;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rRN1/oISdP7ULdOhKzYvraD8wYRNt/68vgsFjlY50Lw=;
	b=zhQ0NDglx7eXdx43L6CpwRcRvG2h3axZ1g6kLBlPW8rSFbog81QXeLa8Ycab7A5GogtE
	 YVtXkzjS4jYzTufregu1prVUMzHROqftOIwgm7s6y+fpxLiZOPAUS55T8LszqqZM6KGWb
	 VXVTrmHCO2mWu9STzs5svcOB1OPGZOQ8jvFRZGLyVFloAKf1SqJ46mgpWpneFk4TRTYGD
	 kKq0YAk1zPaKcbRDHJ4Z8zXOmHKkKbc8l0oH5rBk5nn/b5uXqBZ5M3Weh+JAV2205ro06
	 pSlqzqSZGpmI2UrA7QfFTLyw35Jt1xu5Sk/zJMpiibBlsYzDasLLndAngygD0KJDxXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1cHbpou;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15FA8606A31F;
	Thu, 31 Dec 2026 16:39:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1cHbpou
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 214461F000C4;
	Thu, 31 Dec 2026 16:39:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798735190;
	bh=rRN1/oISdP7ULdOhKzYvraD8wYRNt/68vgsFjlY50Lw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=J1cHbpouoZF5Mf0mRZ9fwuHm/DPldaex9/6cp/f1wWx+QnadsPP2E+o4O3jue4K/C
	 bhkr4sudqU7IaD9/ASp15WdrlXs9kNcZ5fud9xJDZqLNjpmcSJO52IWz4gA6UBBinG
	 L/rDNshJ4bU7WbQVuIHZxorHtlVBNgUwf/YGQqsqfHy83Hct7hBWb2GJ/8mqwEpnLp
	 BImX9F4eAvTC7oIwU1mRRWjSy0+7wZXjoTva4X9x5Wrt6cRjRVQLCSow2VEWU08Eb1
	 24XSR4aSs3o9X4dhv/9gANQW1FJ4kmiiV12F6bDj1tybnifRzcjWXcayjA99e3SuQk
	 YNSK8Cswf7K1w==
Date: Thu, 31 Dec 2026 16:39:40 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Jun Yan <jerrysteve1101@gmail.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Linus Walleij <linusw@kernel.org>
Subject: Re: [PATCH 02/12] dt-bindings: iio: accel: bosch,bmi088: document
 drive-open-drain
Message-ID: <20261231163940.6c7100ef@jic23-hlaptop>
In-Reply-To: <20261231-vigorous-puzzling-serpent-9abb8a@quoll>
References: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
	<20261230082334.1664618-3-jerrysteve1101@gmail.com>
	<20261231-vigorous-puzzling-serpent-9abb8a@quoll>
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

On Thu, 31 Dec 2026 11:15:17 +0100
Krzysztof Kozlowski <krzk@kernel.org> wrote:

> On Wed, Dec 30, 2026 at 04:23:23PM +0800, Jun Yan wrote:
> > The BMI088 accelerometer interrupt pins can be configured as open-drain
> > outputs through the OD bits in the INT1/INT2_IO_CONF registers.  Boards
> > that use open-drain interrupt lines need a way to describe this in the
> > device tree, so document the drive-open-drain property.  
> 
> This looks like repeating same issue as other IIO devices - device
> allows independent configuration but property sets both at the same
> time. This property form pinctrl is for specific pins, so using it for
> entire device feels inappropriate. Not sure how to solve it yet, though.

Maybe we just use the bits of pinctl we want and have a pair of child nodes
I'm not even remotely experienced with the pin control bindings but
I think it would be something like;

    int0-pins {
        pins {
 	    driver-open-drain;
	}
    int1-pins {
        pins {
            drive-open-drain;
        }
    }
+CC Linus W

> Best regards,
> Krzysztof
> 

