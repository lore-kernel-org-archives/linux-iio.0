Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866735;
	b=I2GSZjgWCqQkiOGlufGU2bm4TK9oTxC8J9ownT13aB3PtEcduGwcvJ5nW1V+fY3XCLXn
	 xYXk+bvvlmNoCQXyBe2glzdyHLe2RW8l61y4ramtVmn1Uxnpt5GQqMcZ5kpg5he9f/DSd
	 Dp4hBiqf79WEMdz4tRKS1dkdUJT0PT9Va9eEQHzn68iXYKYLV17/1DyQlynR3A/xZeUSv
	 euh1/pZa6QvhW7kaqfxZjc02SHbXwbqslI7vnH2lVhyrvRzq5bA5nt52lKO5HYTbs4Z8T
	 xDlt2p780+LXEWNr0b2Rk2pd8g8cmcGz+13jGWdx7CEgnlHDFqKDkQyNDflVWbWlEKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866735;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=D/Xb3fac6P5REl+uYwYqseszmtkUI/vQVNc5oMnXCeo=;
	b=1151eiaXaCif+xjGVrDjF0ci8XX0RDLhVjamTc6djujqUJcJw3wtJCaCo647+HiNjJAs
	 KzTFSys3TBrEZo8OrRelsyZIy47cUQcoBNt0fUsciabwAjdMWOtnhCUbd7L4flmR3u0Mh
	 cfO3uYOSoyEujV+bP1jOGczrzWmDfOFxRCBwDGoMIe72nYt7a1DR6W8AE3B1laCYdGbx3
	 1trXOqZyddBAaOa1ne661JTm6WBTB9Uu6ibnWwlLtlVUNyU8MKcrZeL2V7BAyqRqXUmI9
	 +Y4ONpjXGbD0EEANhAtxbidIFyXMQoB0i6p3zURmp1n3WAyq+BZ21WRz+HmDyjNA4Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VzGel7TE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 325DF606A31A;
	Thu, 10 Dec 2026 01:38:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VzGel7TE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F196E1F00936;
	Thu, 10 Dec 2026 01:38:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796866734;
	bh=D/Xb3fac6P5REl+uYwYqseszmtkUI/vQVNc5oMnXCeo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=VzGel7TEuB+NwSv9isp3q8mw5+tPDj3dkhxrpKTm3Bem4slRA2PHgcPLDuNto1D8E
	 I0jZd+6IdKHX0N7T+LJU9sq+yVwFSlgPrG9jFfbf5hbUr8+1SIJVPPdE/PeIgic2Of
	 JrQnV2SAhN5+e0wywiw9MJwYoWyo6v/6zlTHT6BeMbOpi38KxUfXDzIwwjXsNPyMoQ
	 xU/lA6sl3VwjJf7GpHAGXe8eLO/VRHctlaExd8tGfL37hxpoNKPzD5xPnx8sOBvt+Q
	 dK5edzDtZQo99527+9SIVlJPfwd+CrBg8me0tv8iw8rPMXYDsOA+FF9n2Tie3ho+Pg
	 xvg32qBtr9z5A==
Date: Thu, 10 Dec 2026 01:38:47 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Matti Vaittinen <mazziesaccount@gmail.com>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>, Robert IJtsma
 <robertijtsma@gmail.com>, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 2/2] iio: light: add ams OSRAM TCS3430 XYZ and
 ambient light sensor driver
Message-ID: <20261210013847.2abde4b4@jic23-hlaptop>
In-Reply-To: <0be23e40-2141-41dc-99f2-53919edfc1b0@gmail.com>
References: <20261206-iio-tcs3430-v5-0-2b7a3318913a@gmail.com>
	<20261206-iio-tcs3430-v5-2-2b7a3318913a@gmail.com>
	<axafvRaD8vIEnxzP@ashevche-desk.local>
	<CAPcTEm_dZjWEw_Eroc4sZBNR-869EEyi5TvQe_65otrZv2pX=g@mail.gmail.com>
	<3f531a2a-2a8d-401c-9bc2-a277bdac6da2@gmail.com>
	<axbbpqhi7GNlwPtV@ashevche-desk.local>
	<20261208003049.64c21036@jic23-hlaptop>
	<0be23e40-2141-41dc-99f2-53919edfc1b0@gmail.com>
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

On Tue, 8 Dec 2026 09:52:39 +0200
Matti Vaittinen <mazziesaccount@gmail.com> wrote:

> On 08/12/2026 02:30, Jonathan Cameron wrote:
> > On Mon, 7 Dec 2026 18:15:34 +0200
> > Andy Shevchenko <andriy.shevchenko@intel.com> wrote:
> >   
> >> On Mon, Dec 07, 2026 at 03:32:08PM +0200, Matti Vaittinen wrote:  
> >>> On 07/12/2026 15:18, Robert IJtsma wrote:  
> >>>> On Mon, Dec 07, 2026 at 01:59:57PM +0200, Andy Shevchenko wrote:  
> >>
> >> ...
> >>  
> >>>>>> +	ret = iio_gts_find_new_gain_by_gain_time_min(gts, prev_gain,
> >>>>>> +						     prev_time, val2,
> >>>>>> +						     &new_gain, &gain_in_range);
> >>>>>> +	if (ret)
> >>>>>> +		return ret;
> >>>>>> +	if (!gain_in_range)
> >>>>>> +		dev_dbg(dev, "optimal gain out of range for integration time %d\n", val2);  
> >>>>>
> >>>>> Why is it not a problem? new_gain is still supplied below...  
> >>>>
> >>>> When the ideal gain needed to keep the scale constant at a longer
> >>>> integration time falls below 1x, iio_gts_find_new_gain_by_gain_time_min()
> >>>> sets gain_in_range = false and clamps new_gain to the minimum supported
> >>>> hardware gain (1x) so the integration-time change still succeeds without
> >>>> saturating. I'll add a brief comment and clarify the dev_dbg() message in
> >>>> v6 (and move 'i' into the for-loop header in probe).  
> >>>
> >>> I think you're using this API for the exact purpose it was written for. I
> >>> see this exactly same usage pattern in all drivers using it. I don't think
> >>> there is anything exceptional here. Hence, I am not sure it warrants a
> >>> comment. (Not against one though, assuming people see it worthy. It's just a
> >>> bit 'meh' to me, if we end up replicating the same comment in all drivers
> >>> using this API. Especially so, because it seems to me this is the sole
> >>> purpose it exists.)  
> >>
> >> Means that API is not ideal. Or this debug message is confusing and should not
> >> be put in the first place.
> >>
> >> Taking your comment, Matti, I tend to suggest dropping the debug message
> >> altogether. If we ever need that, the GTS APIs should do that for all users
> >> (if it's considered helpful).
> >>  
> > Dropping the message works for me.  Longer term could indeed move it into
> > the call so everyone gets the 'unsolveable maths problem' message.  
> 
> I am probably not the one debugging this if users see problems. ;) 
> Hence, I am not going to insist on keeping the debug message. My opinion 
> is that, dropping a debug message when driver does something which is 
> not quite what user asked for, "to ease driver code reading", might be a 
> poor tradeoff.
> 
> I was about to write that I think this was quite straightforward case, 
> where the integration time and gain are same for all channels. If that 
> was the case, then it should be pretty easy for user to see why the 
> scale changed.
> 
> I did a tad more reading and noticed that the scale is not shared, and 
> each of the channels has own gts-entry. I feel like I am trying to run 
> after a train which left the station already an hour ago... Yep, I know 
> I am late with this but - does the hardware have a per-channel gain 
> setting, or does the gain and integration time both affect all the 
> channels? (I think yes). Furthermore, I think that the reason for 
> per/channels gts-entries is the different "max_scale". I mean, both 
> possible gains and possible integration times are same for all channels, 
> but same gain and time pair will cause different scale on each channel.

Yes, I think you have this right.  The issue is that we have 4 channels
with 'real scales' (and one without but gloss over that) because we have
illuminance (well defined light curves), and CIE RGB, each of which are
well defined.  The snag is there are constant mutipliers to get to the
right unit for each of them.

> 
> Thus, if time-change is compensated by a gain-change for one channel, it 
> gets compensated for all channels(?) I hope I got this right. And this 
> is why it is enough to do this compensation-hassle for one channel.

Any change will affect them all.

> 
> I feel this is sub-optimal. The GTS should support this type of 
> device(s) better. As far as I understand, we really have just one set of 
> gains and times, and one gts-entry should suffice - we should just have 
> a way to have multiple max_scales associated with the times and gains.

A extra linear multiplier would indeed work. I'm not sure it needs to
be in GTS, can just apply it at the 'surface'. So map down into one
share set of GTS scale, it, etc.

I left the other comments as I don't really care either way on
the print and the other bits about the driver are things for
the author to address not me. Thanks!

Jonathan

> 

