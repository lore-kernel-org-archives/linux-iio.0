Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866057;
	b=yef4G7J4s6YIuiYkBztQ36jFiUwg7gdx79B3kTHNzwkuYqNNML0EKraYjBUiIVXO96df
	 UXsSd5ct25h6huui3ggBawAaMbi5OAXw8QVVnA/8evFgS0EEIS4YByXzXxyDpgxIHuFu1
	 fAUpc+lnHVHPX0/ouOfIDlK7ILgJo056gv7ukCJ3FLUlwJ7Ksu0X0U1LiXqRLmWo7nVPb
	 6yTO7P4Z2fJ55rMiWGYWpak3v+wfzvENOwZx+K8IHjphdGULneiAEzmOPf2AxmyhVUX4A
	 3oSSgNpycT6h2y8yKYeR/QzFVJg6xhEqIz81rMi3ioO0D4gfV6io63Z/ZhXHIZahDBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866057;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=P9OmMyOT3wfmvBtsH69OIK6m6NaTp+M/1yRYoLYxOks=;
	b=mFPorE4UGiqijQUwdR2aPrJKSn4C62+1bKLxIpzvRBoGMP1LeahxB0mTmMpxpcoWnFco
	 p0NJGNFv9wvPzKm5Ade+jPjqyMKsxGgfGpmlzFjhY5lsvs57fiVM/hEWQ4mbmPwATe63T
	 FbiFweekM+TbAFx/76GV19AWapJ2ztNPm2JzahsiCgDKyhozjKfDpBe+i+bN06W9ktYhf
	 HjIsf89fYmCvPyiTMUl9JbOvWemk9wSyaNoFG3AMxCVoYDn/FF37IF4s60BUN+zVqvkbc
	 R1KGg/uQrwRWVL02gBGcmxGjxSkfxiOLL1UrzOirpcrNPyPJFhyjWXh1OWTfHB8jP5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vsb56qk2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A958606A31A;
	Thu, 10 Dec 2026 01:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vsb56qk2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA0821F0092B;
	Thu, 10 Dec 2026 01:27:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796866056;
	bh=P9OmMyOT3wfmvBtsH69OIK6m6NaTp+M/1yRYoLYxOks=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Vsb56qk2CL2ShM2uVFnbR16FtqAtHg/BB6tozbuQrj8p3p39Uwt700+NVyi/dzyRm
	 UrF5y6AWNcHvY62mr+hnwaDrJft53BtvHRel9kepuGeuH/7Ra3WYlu5sBPqPouhks4
	 bP6UvktkHIlC51T10BAF1HO9xab0cOyE6v413KFfORDc4CGf0x8fWBuaWq9NWWDX3P
	 +uEAvLBjpA8Og00F9hpDcw3HnHnFO2wPOKYFwsmlIyBOGi0MnkT2frc9I6GJkIfeeQ
	 MZsWXNEIaYDo0UhnVTAxRH2JSMzNtvLMuvw44shcfpskPorSEYwFaTqDZhvD8arqmi
	 6g7u4ZMfZ0/8g==
Date: Thu, 10 Dec 2026 01:27:30 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Gerard Marull-Paretas <gerard@teslabs.com>, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, mcoquelin.stm32@gmail.com,
 alexandre.torgue@foss.st.com, fabrice.gasnier@foss.st.com,
 dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2] dt-bindings: iio: adc: st,stm32-adc: add temperature
 sensor calibration cells
Message-ID: <20261210012730.7db5161c@jic23-hlaptop>
In-Reply-To: <20261209-agile-marvellous-dragon-d8ccbf@quoll>
References: <20261203165214.54424-1-gerard@teslabs.com>
	<20261209-agile-marvellous-dragon-d8ccbf@quoll>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Wed, 9 Dec 2026 09:42:33 +0100
Krzysztof Kozlowski <krzk@kernel.org> wrote:

> On Thu, Dec 03, 2026 at 05:52:14PM +0100, Gerard Marull-Paretas wrote:
> > The internal temperature sensor of the STM32H7, STM32MP13 and STM32MP15
> > ADCs is calibrated in the factory at two temperatures, and its
> > calibration data (TS_CAL1 and TS_CAL2) is stored in a read-only area,
> > along with the internal voltage reference calibration (VREFINT_CAL).
> > 
> > Only the vrefint calibration can be passed to an ADC today. Allow the
> > two temperature sensor calibration points to be passed as nvmem cells as
> > well, so the ADC the temperature sensor is connected to can convert its
> > readings.
> > 
> > No Linux driver reads these cells yet: on the STM32MP1, the dedicated
> > digital temperature sensor is used for thermal protection instead, and
> > the STM32H7 device trees are deprecated. The binding is also used to
> > describe these SoCs outside Linux, though: PebbleOS describes the
> > STM32H747 with it and reads the temperature sensor through the ADC
> > using these cells.  
> 
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> 
Applied to the togreg branch of iio.git. Lined up for the merge window that
opens in 10 days or so.

Thanks,

Jonathan

> Best regards,
> Krzysztof
> 

