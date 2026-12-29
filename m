Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798574373;
	b=e0qZMwShoCXLWfGyEKnSWJMh1JzHaJjIMCsNWBClEBKY1556nP9NBzsly0fgSpJ/hTcZ
	 OVg6HrAoJ65iTPku2i63v92Rlq+iVjDPuZ95Ym9YtesuDOwN0/1xZL1I0Xd7+2Ltm/x1d
	 89u3Rh4T6kMMiO0MtJZm0dMWXRCUm8czbPQvvjlDrpiiZReobssAgsziJEcQT9Mg5aSiU
	 lxtTGOFkI6DpnwZAUoCmlN9pKWwhETq6o/VwB7fdVVC95aFT8VyfM3pe4uwcjy+ivobWp
	 xt8Rh/l44225XxWYldDYwKQGW+SeYD6or8pYoDhqDImX/44nbww86x8gXh5IpL3Ix+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798574373;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=D6yFlOifGAMMhyeN6rsuu1Pul0buY3EQNLah8b7XQ2Q=;
	b=XHZ7wn4oU6VZHlh6H8iEXztGvtCbUpaC8HbX+1pZIZaLAFEdimXGOizENxkEGM8Uzaxz
	 +ZMzypfYaTSwuOJSoJtP547H67XJhbY9MZz1XyB4Pjv+KLIkVGO0ygvEcmICzTPf/DC+J
	 KLHSrMHndIvoF+pjHX11vJPFh1tuqoXuXbNrDi1NJYhntynIsCRFlUp8zhi1O08sqocnS
	 P9iStC04MsXs4aisFizlOj0VA2PTMwMLrpxziWwrVb9fuhG5dg/7P36f96aBlon7j0C82
	 ZLCmI32VkX5c+SfVIQ9NeGCOa/ccSJ2micvU4bcJjRn9iEVZ5Vh0s6hc60gLHHatVWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fITIIqqJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28037606A31F;
	Tue, 29 Dec 2026 19:59:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fITIIqqJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BBD51F000D9;
	Tue, 29 Dec 2026 19:59:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798574373;
	bh=D6yFlOifGAMMhyeN6rsuu1Pul0buY3EQNLah8b7XQ2Q=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=fITIIqqJxdrMYIbuZnr+OzFRYqkBpKcoxpcVrgogLdUDcc4ZPOmal0qIAMzNU0dXT
	 beFXRxWBpu6yLNAawBiDyl08YI6fgSrJ4cK6XB2C9wxYWpZM4ck8wSrmFHuzdzBLr0
	 6V+u+7YU53LJpUGN2qSpEV+aNC8TXotTgVAcFEyE9Q5eRwf7Oq7Rs7+k+OMYmWm2FN
	 /nQw0qViWff4uQDDrTc+tlmRG3Ke7s/dx/RmS80ub644cYJZgCHc7GXqlFIvZ0JOuw
	 /K5YI2Ub6hlTy7b5sDmjdBWnYji7unyoC9foeDd3lNSoAjCIWYhT9wfviTNjhvB2zo
	 9zuLhQchX2gSw==
Date: Tue, 29 Dec 2026 19:59:21 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Rodrigo Alencar via B4 Relay
 <devnull+rodrigo.alencar.analog.com@kernel.org>
Cc: rodrigo.alencar@analog.com, George Mois <george.mois@analog.com>,
 linux-iio@vger.kernel.org, linux@analog.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Michael Hennerich
 <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH v2 06/11] iio: frequency: admv1355: add automatic LO
 nulling
Message-ID: <20261229195921.2c0a33dd@jic23-hlaptop>
In-Reply-To: <20261221-admv1355-driver-v2-6-c8e081967204@analog.com>
References: <20261221-admv1355-driver-v2-0-c8e081967204@analog.com>
	<20261221-admv1355-driver-v2-6-c8e081967204@analog.com>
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

On Mon, 21 Dec 2026 10:16:01 +0000
Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org> wrote:

> From: Rodrigo Alencar <rodrigo.alencar@analog.com>
> 
> The device has an automatic LO nulling loop that measures the LO leakage
> with the internal ADC and envelope detector, and minimizes it by
> adjusting the I/Q LO nulling offset currents. It is supported with the
> complex IF and IF hybrid inputs, and for LO input frequencies from
> 12.5 GHz. With the baseband input, running it returns -EOPNOTSUPP.

Add some info here on why this might be needed at runtime as opposed
to for instance just doing it unconditionally at driver probe (+ where
you need to redo it because some other action destroyed the calibration).

Many of the calibrate controls we have are there because the device requires
some external setup to do the calibration, rather than being something
purely internal which is what I think is going on here.

> 
> Add the in_altvoltage0_calibbias_calibration attribute, following the
> calibbias_calibration naming of the ad7746 driver, to run the loop as
> described in the datasheet Rev. A: set up the ADC and the LO nulling
> block, tap the envelope detector of the selected RF band, run the loop
> for 1 ms and then stop it. The power-down and ADC mux settings, which
> the sequence changes, are restored afterwards. If the loop cannot be
> run, the previous offsets stay selected.
> 
> The loop selects the automatic I/Q offsets, which the device keeps
> internally. Writing a calibbias attribute of the LO I/Q channels
> afterwards disables the loop and switches both paths back to the manual
> offsets, as the datasheet describes for manual LO nulling.
> 
> A temperature read also runs the loop, with the ADC on the temperature
> sensor, which loses the automatic offsets. So after each temperature
> read, even a failed one, run the automatic LO nulling again if it is in
> use, unless it is no longer supported by the input and LO frequency.
> 
> Signed-off-by: Rodrigo Alencar <rodrigo.alencar@analog.com>

