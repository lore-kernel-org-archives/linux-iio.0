Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382505;
	b=oqd8knX/DmRZSqXuHantPETFIGaHelzicxZSpd2P9a8A+niwNVUr0UtDcFbnMSeJwuaJ
	 wps1D9OmWJt84wDT4/lm83ZSUS/5XqSfIkVzKD0bJdbXeMnygaAQR56UUXl5CZUGOQP3k
	 EJjlMKLZpQGgGlWxtV4lokR06T/rmH5eU+WMkANZHOWvEAVJWScPIYBZ10p9D09SQsfQb
	 D+t/Bei6S2L0BOd9dMK/clgc+mgP4srq5mAo+vmFJmQnOaw8mwq/cs7r9P/9ggUZtakEn
	 pULm/KuS6m/dRtL7xQPFLuRq64vn0ywDt+wADugxuT3YjIwuOi9aYlVATq8Lci+Kg4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382505;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mCNT3JIz3VOoCbiz+7j8CYrszW9Q5JhQRJYnKU/KB2U=;
	b=SVV8oUqS+FRKFd4hYTbp90K3eUF0UBVv6045LpMOFybkF6GhQU8qPzTZL3vrbfepHXe2
	 x2QUdX4AmNZFhVckjkHcQOae9GRRXBivfCRNtJpLsSpc6WR38Jo5atszUiAuBKLiBLvvY
	 VdbzOxc0MdsaZ09BQx209OoNQbizea1wzJLPD0jvxFCkm/1LkxBUMzYw9ksfg0yvhdKU5
	 +BraxJ7NGTmuU/3lklkRXLnoYtt3XekcYESSTO1G3HWbMvgb58SR/cXwZiKi1lfLNEn+d
	 XGs9iWEfvZx53X6iJxSMuXahWpvMqTKtwX9UfHJsjFoHjA70PWP3drDAFgB+gdFK4oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KASeWjZo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5EE6606A31D;
	Wed, 16 Dec 2026 00:55:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KASeWjZo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F0C91F00936;
	Wed, 16 Dec 2026 00:55:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797382505;
	bh=mCNT3JIz3VOoCbiz+7j8CYrszW9Q5JhQRJYnKU/KB2U=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=KASeWjZosZ85p6+5q9zy1Ydz32wRxr/NkcTojvANpn7ac/OQoTsXw/0TY2gllU5Pi
	 03LSj4bh2VfmKoJKtNjUg80rInd++9L6URg4MctCd9nVj8p8P62K5C1LaMBB4iLJmB
	 Z8sEXT5810LMd++K86/CWq5klttPUUiZsVK2UtBuEapByQ2fnvaCFyTb0TYs8shVGO
	 l1MHHM5P3T44hT/znv8GeLAU4zQZcxtz5N0NeUAm7y0BiCwVY3TT0j3TfCjacFUmxh
	 7EiTgTxtSCF73lmcIJ1HYI9tFQegCri+ZnjnxRq8yaPoSizODPqkIVL9HlKQwhxhO/
	 zp+EnQQNopX+A==
Date: Wed, 16 Dec 2026 00:55:00 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Janani Sunil <jananisunil.dev@gmail.com>
Cc: Janani Sunil <janani.sunil@analog.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux@analog.com,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org
Subject: Re: [PATCH 3/3] Documentation: ABI: Document AD7768 modulator
 frequency
Message-ID: <20261216005500.6e386786@jic23-hlaptop>
In-Reply-To: <92c53e75-40a1-439f-b063-84f9c11eb0a0@gmail.com>
References: <20261209-ad7768-power-mode-v1-0-0489ab11896d@analog.com>
	<20261209-ad7768-power-mode-v1-3-0489ab11896d@analog.com>
	<20261214030415.6171b8af@jic23-hlaptop>
	<92c53e75-40a1-439f-b063-84f9c11eb0a0@gmail.com>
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

On Mon, 14 Dec 2026 16:16:21 +0100
Janani Sunil <jananisunil.dev@gmail.com> wrote:

> On 12/14/26 04:04, Jonathan Cameron wrote:
> > On Wed, 9 Dec 2026 14:45:51 +0100
> > Janani Sunil <janani.sunil@analog.com> wrote:
> >  
> >> Document the device-wide modulator-frequency controls, their
> >> relationship to power mode and per-channel sampling frequency, and the
> >> decimation-preserving update behavior.
> >>
> >> Signed-off-by: Janani Sunil <janani.sunil@analog.com>  
> > https://sashiko.dev/#/patchset/20261209-ad7768-power-mode-v1-0-0489ab11896d%40analog.com
> >
> > Has various feedback on the series.  Make sure you take a look.
> >
> > This description is useful because it makes me wonder if
> > the existing oversampling_ratio ABI can be used here.
> >
> > If not I don't mind adding new ABI but I would like to understand why it
> > isn't appropriate.  Oversampling and decimation are pretty much different
> > ways of looking at the same thing.
> >
> > Jonathan
> >
> >  
> >> ---
> >>   Documentation/ABI/testing/sysfs-bus-iio-adc-ad7768 | 22 ++++++++
> >>   Documentation/iio/ad7768.rst                       | 59 +++++++++++++++-------
> >>   MAINTAINERS                                        |  1 +
> >>   3 files changed, 64 insertions(+), 18 deletions(-)
> >>
> >> diff --git a/Documentation/ABI/testing/sysfs-bus-iio-adc-ad7768 b/Documentation/ABI/testing/sysfs-bus-iio-adc-ad7768
> >> new file mode 100644
> >> index 000000000000..272cd4f56d7b
> >> --- /dev/null
> >> +++ b/Documentation/ABI/testing/sysfs-bus-iio-adc-ad7768
> >> @@ -0,0 +1,22 @@
> >> +What:		/sys/bus/iio/devices/iio:deviceX/modulator_frequency
> >> +KernelVersion:	7.4
> >> +Contact:	linux-iio@vger.kernel.org
> >> +Description:
> >> +		Sets the requested device-wide ADC modulator frequency in Hz. The
> >> +		selected frequency and corresponding power mode are applied when
> >> +		buffered capture starts. The available frequencies are derived from
> >> +		the input master clock and the MCLK divider settings supported by the
> >> +		device.
> >> +
> >> +		The output sampling frequency of each channel is the modulator
> >> +		frequency divided by that channel mode's digital filter decimation
> >> +		ratio. Changing the modulator frequency preserves each channel's
> >> +		decimation setting and updates its requested sampling frequency. It
> >> +		also changes the set of available per-channel sampling frequencies.  
> > It is a bit messy because the filter type is non trivial but in some sense
> > decimation rates here correspond to oversampling ratio for which we have
> > existing ABI.  Might be worth considering if we can make that fit rather than
> > introducing this new rather harder to understand extra frequency.
> >
> >  
> The idea here is to allow the user to select the operating point of the device via the modulator frequency, which corresponds to its respective power mode.
> For example- a 32ksps and a 16ksps can be achieved with an x32 and x64 at 1.024MHz (low power mode), or x256 and x512 at 8.192MHz (fast mode). The control proposed here allows the user to decide the power and noise operating points via the modulator frequency and uses the existing sampling_frequency attribute to program them.
> 

Understood. Looking at it a different way, sampling frequency controls
the rate we get data at.  Oversampling controls how many more actual samples
are taken and fed into the filters. So 32Ksps sampling_frequency
with oversampling of 32 vs 256 gives you a similar interface using standard
ABI.  It just depends on what you look on as the controlling variable. If it's
sampling_frequency then you are interested in how much higher the modulator
frequency is == oversampling.  If you look on it as the modulator frequency
being the control, then you are interested in how much it is divided by
to get the data rate. That fits better with this new proposed control.

The only slightly different bit about this is that typical ADC oversampling
goes through a simple box filter giving us an average whereas this is using
a sinc filter which has nicer properties.

Jonathan



> Best Regards,
> Janani Sunil
> 
> 

