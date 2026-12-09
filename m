Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805757;
	b=A9UXgkzdnLJBLJCPkhzOKRqnkFBt9rA7I/EWvGFw/hkutWW7LKbii7Hk+9fnEr67wLIV
	 QTw7LXt94FzTU3xyiouBAXiZ/n6n4LkJLwptMp8bvjN/sqs0RmOWdFUqqCIVn39gy0lv8
	 yzuf9dTzKEK5H3F385fIPTlChCvx9gkPNWeSpDSDs46i8tZGMwOqKTljod3L4dU6bE6oH
	 kS0JBts2eGYNW+EVZMLWf5dSDpcQXXxzJgpJwQ487lDRMxmGnEs4cWIKUySIHvGDm+B9G
	 0kXzQ6sEBG23YgQSPTDO5O/eD4NSw2KJT5tPTRQ5J2HED5cvACV3fd80UD2R5A+ZaAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805757;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KpATW8QiXigDvpM24/fvHApAI78Fo5xLTK3Ner9iWH0=;
	b=MCm6gzQXc6qcj2tP3H3xJ7JhKL0Z1mYPi8QUcPGyhaiwBECLbOaZbKwcJbu711I+eUfz
	 yKExUn15NNgbv7xYy/w9977oQNGyVoOptzFGSM/1Yxgv4Ttyf0bgdyQcBszd9uz0vM2x4
	 jeONwFwb4OAjkaKG6Cu3p0hhimCVkj9cpcbp12YASi/V5B8vj5R+I2wiGLAxg0QYCrbVD
	 s1CImuEgndpbPuSdQl1eynqDMUsGMoV654cJx2Y/9FCYGZE0Vladaq0+NB6xvZwDRQOtY
	 eGzrvcK4p2QtVJr+eu0qSc0aZ20F+3kA89CPT5POPckHkZnf6lGmRjeAIMi4s1E0XYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fC4iPy65;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 468E5606A31D;
	Wed,  9 Dec 2026 08:42:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fC4iPy65
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49E151F0092B;
	Wed,  9 Dec 2026 08:42:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796805757;
	bh=KpATW8QiXigDvpM24/fvHApAI78Fo5xLTK3Ner9iWH0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fC4iPy65HWkbaIoW/I7T5MtvVs1/uqQ6PCimlgAIQJKWXmS3pUt0Uqb9ek9pn/+aX
	 FnZ6Jt0B92ipFJ4VEHwmfCpJ+H4xEoYfkX2UxlVyw988jf5hdj8DHe7v7uHSu6LKAG
	 2c3qUijLquzhGDlbuGgGaYZVVf9pe/x+x7XcBbfUmO+/q6jDlh4oInshENHLIhXoqM
	 7bfO17DEmeNzdk7Qkv+DfFL8G0PPo+SmtB/blCOo/WtwKGEX5OjMgeQ3jPzRidFRBl
	 x6J+YFietZGxS/KXsZ3o4SxVk25QvwUjBJziPvWfdkrUa9Ml641knwXaEfcYr5yDA/
	 qhTwr9c7dR93g==
Date: Wed, 9 Dec 2026 09:42:33 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Gerard Marull-Paretas <gerard@teslabs.com>
Cc: jic23@kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, 
	fabrice.gasnier@foss.st.com, dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org, 
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2] dt-bindings: iio: adc: st,stm32-adc: add temperature
 sensor calibration cells
Message-ID: <20261209-agile-marvellous-dragon-d8ccbf@quoll>
References: <20261203165214.54424-1-gerard@teslabs.com>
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
In-Reply-To: <20261203165214.54424-1-gerard@teslabs.com>

On Thu, Dec 03, 2026 at 05:52:14PM +0100, Gerard Marull-Paretas wrote:
> The internal temperature sensor of the STM32H7, STM32MP13 and STM32MP15
> ADCs is calibrated in the factory at two temperatures, and its
> calibration data (TS_CAL1 and TS_CAL2) is stored in a read-only area,
> along with the internal voltage reference calibration (VREFINT_CAL).
> 
> Only the vrefint calibration can be passed to an ADC today. Allow the
> two temperature sensor calibration points to be passed as nvmem cells as
> well, so the ADC the temperature sensor is connected to can convert its
> readings.
> 
> No Linux driver reads these cells yet: on the STM32MP1, the dedicated
> digital temperature sensor is used for thermal protection instead, and
> the STM32H7 device trees are deprecated. The binding is also used to
> describe these SoCs outside Linux, though: PebbleOS describes the
> STM32H747 with it and reads the temperature sensor through the ADC
> using these cells.


Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

