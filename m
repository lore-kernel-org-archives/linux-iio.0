Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797780776;
	b=ye9YHHvPjrHajnRVzkFdL+aWf19CYf2CDj9HZkdfHyP0p4A46lX0a6HwlMBaY1TwRK6O
	 CSMjP4RhvQBNh7K/Jkkx85wjeLi+WiXMTkxuYUDNkMbcz+u8zVY5dQeA3/z2th7Y0e4lT
	 ittSB+G76UIwwCH34qbPSHxWqi9a83lbnesi3tkc91uesAmtcUTmaDGlMd/kqATztMHJF
	 00qDb7C9zRcN5rM4pVlYsxp+M+6L52jdmiaW8M474kI+UDFhg5i+V0PsEnFmbrnoNtH3g
	 bmBMdwMxZjkEIn/oIpPNaxynOBQJC7ipRXYrQ/s2UZe3degagIs9cMLkrJaeN+NUI9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797780776;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=399leCE0JwAWo2m3chUK9P8zazzTIMmH0+gmthJ8i9Q=;
	b=sMfqI5sTppZrK8aeuLYy9OEybRPGCSVZbe3tqAA20RvCxgyaOuCEd/Qv8YDoxeiWgpJJ
	 4XM3DOJX6dBY2IK00LPAuxKpB/+8xz6XW1U+/O3+K3QOnhmcJ1qeSJOjcdVczNbj24JhM
	 Cq8DOVdNy2BX6Fer3/mOrxrYxp5DeVJHuYWmk+TtcTjeaSgPMPUFavycgrQAgwxMSDft7
	 D6Oq2TrpWa+jVYJbmY6IzQ+dh7Cjj4oxM1sdVB/vSLlM1+Q2zreuvGUMSK9BPX0+yKd24
	 lzkBlVaVT+HEXYP7AHWOq5X0K5fsrRow3b8lJxoOj0peltX9L8eOWMmqyPXEwSTGLfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i3Cs3yc1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C7FE606A31A;
	Sun, 20 Dec 2026 15:32:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i3Cs3yc1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 181C21F000D9;
	Sun, 20 Dec 2026 15:32:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797780776;
	bh=399leCE0JwAWo2m3chUK9P8zazzTIMmH0+gmthJ8i9Q=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=i3Cs3yc1F2AGXdllqEr2hO/9cR7SDGx7s6lyle/qInMzSH8kPE1F5sWjqZI6LTPNi
	 bFQHPSuss7+NpdY0n+S+VjL3TIpCNosYUndcQQS+DGHNGYbPG+eKfahHrZe5dpz5I4
	 hHn8/uZ+gmROVUxPlZcB5N3kYSBp9Huv0/wR9DRNwbcL0qMjHFRD4Po9lbXG5H9twN
	 ZYGHNJ4Ptq8xOFzoztaL+Vp8IlsxeAXhUz9l7hmvImAXJduR+TT84fesA1Jn6Qc75u
	 Vu2LjN5d+RYOE72EHCaloduFCBN3qfVaKewCV1fZ4IxnwwkTFnMpGBKTk07cFidPJC
	 z9Oawj6T0Uk5A==
Date: Sun, 20 Dec 2026 15:32:47 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: AYUSH KUMAR <ayushkumar2.0ds@gmail.com>, dlechner@baylibre.com,
 nuno.sa@analog.com, andy@kernel.org, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] iio: adc: ti-ads1100: fix unbalanced regulator
 disable at unbind
Message-ID: <20261220153247.289fe92b@jic23-hlaptop>
In-Reply-To: <ayW7h2fsPM9XVgl6@ashevche-desk.local>
References: <20261218193133.34932-1-ayushkumar2.0ds@gmail.com>
	<ayWo9Z3M_zi_3ghE@ashevche-desk.local>
	<CANGTaSrZjKvmrJ=QW5KBid9yXH-D=+i2BTSsc2CLkFEGTyRJpw@mail.gmail.com>
	<ayW7h2fsPM9XVgl6@ashevche-desk.local>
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

On Sat, 19 Dec 2026 01:02:31 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Sat, Dec 19, 2026 at 04:21:12AM +0530, AYUSH KUMAR wrote:
> > On Sat, Dec 19, 2026 at 3:13 AM Andy Shevchenko wrote:  
> > > > +     bool vdd_enabled;  
> > >
> > > Can we use regulator_is_enabled() instead of this?  
> > 
> > I don't think so. It tells whether the regulator itself is on, not
> > whether this driver still holds an enable on it. If vdd is shared with
> > another device, is always-on, or is the dummy regulator (as in the
> > warning in the commit message), it returns 1 after runtime suspend
> > too, so the second regulator_disable() would still run and warn.
> > 
> > I can add this to the commit message if you want a v4.  
> 
> Better to add it to the code when explaining the variable.
> 

Note sure I want to have statements about what other drivers might have done
in this driver so I added
@@ -79,7 +79,7 @@ struct ads1100_data {
        const struct ads1100_config *chip_info;
        u8 config;
        bool supports_data_rate;
-       bool vdd_enabled;
+       bool vdd_enabled; /* Tracks if driver requested enable */
 };


And applied to the testing branch of iio.git.

Thanks,

Jonathan
