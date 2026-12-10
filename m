Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906482;
	b=SCiFYW7IzIg7ij+jfO1gCW4YbKUGx1Sf7C1P5hgo6LCZIAheCoK7xSLk0V1ZqAUE9rjJ
	 5bQbWTZx48o14S6Ig9sv+j+WXBDWiPvR3MwnX+Cvb+IbUreDfprQ8FOOW/+gGi4O/daNV
	 /cq+j7Gz1v7y+czKWSWJ26WNWM427yUkymGlG10QfBs3vTpbclbDU1WoXvDZH+slt68/r
	 6dciBSQzmFjKb+k46nEucTBC/j6hb4TUHsg8w8iRhXtd7JEs2P/rf2gVpw7ZWmWuiMl9q
	 9FnivcLNcV8rKi9anwmeBCDbOl5q0yBMRGJYeRmcxh/H0EAft0419GIxlkAhWQa+0PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906482;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bz0ZET2vi2fhSyX177wxAY5jAfUXHe0mzwGb+MTpWT4=;
	b=xnvLo2hSSToU3K0TXO3BajYc5ShTyLBxBxj5+ynIy7441LNZmD8LaffDh4CNXMBaKvMC
	 zurGXA/jaf8MyN/1bpEGb/XcMLDNwP/HLAnlrvrsPgDPpK/1ARKP9N2AYyd/oC/kVPtS6
	 8qsrX6qeWX+8lu8GLmcnfTV45bop0yxEjqIwsTFMb4RPNADhE5MXe8VoGUn8GrYTFrvhT
	 JPVLoYsgDh6TqFnyYB4yz6WTqd2CJGau264ESbEX8xK/3WmWO/WFdY5LFTUrN9HIBIlFK
	 jzKnU57W/C4zqxSmOnasK2gmOTSqZXXooT+J99XR81vUxYOE5uJ54Lc/olT4RKth8FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VNJOrAdl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47CB1606A31A;
	Thu, 10 Dec 2026 12:41:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VNJOrAdl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFA4B1F00936;
	Thu, 10 Dec 2026 12:41:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906482;
	bh=bz0ZET2vi2fhSyX177wxAY5jAfUXHe0mzwGb+MTpWT4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VNJOrAdloyU8TvELCYJagYghkxgDqoHjWPz5Dy9A3O3O4E+7CSBxf20ElbbsNveh1
	 flLNk3ebOUMlhcIUifEGkueCApgZiUdOMzobyIoz2Jr3uT94EZMDCb/V+oGmtkahOq
	 76A4xKJ8H+C3HznWzOyGelgHGaNX7gjpfGQ1jFhB9lROUO0OUw3aji0oVnogbTRJcy
	 BVnuGYrPLvwqXlIFSFJY5zVrC4BtyhD/6ibuQpAPV+Ny5nxXXTSWhyt2SxQEOqClyT
	 Kxt+7U3hxchxzmtVOgQOJqot+KFjr5+xXm+7bdhrsctPskKFANdee8YeXyCRwt77fa
	 d4Q/mpu1GCwPw==
Date: Thu, 10 Dec 2026 20:41:17 +0800
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Daniel Balint <dbalint@google.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Lee Jones <lee@kernel.org>,
	Benson Leung <bleung@chromium.org>,
	Guenter Roeck <groeck@chromium.org>,
	Gwendal Grignou <gwendal@chromium.org>, mwojtas@google.com,
	linux-iio@vger.kernel.org, chrome-platform@lists.linux.dev,
	mfd@lists.linux.dev, linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/2] iio: adc: add cros_ec_pwrmon driver
Message-ID: <axqd7QKlal1MZ8Rt@tzungbi-laptop>
References: <20261208115556.3427527-1-dbalint@google.com>
 <20261208115556.3427527-2-dbalint@google.com>
 <axk87KPkjKPdnHep@tzungbi-laptop>
 <20261210111106.1332754-1-dbalint@google.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210111106.1332754-1-dbalint@google.com>

On Thu, Dec 10, 2026 at 11:11:06AM +0000, Daniel Balint wrote:
> On Wed, Dec 09, 2026 at 07:35:08PM +0800, Tzung-Bi Shih wrote:
> > The patch looks good to me, but Sashiko raised [1] a few issues worth
> > addressing:
> >
> > - [Medium] iio: adc: cros_ec_pwrmon: stale MKBP events corrupt subsequent
> >   latches
> >   - I'm not sure there is a good way to prevent delayed MKBP events from
> >     corrupting subsequent latches given the current protocol.
> >   - Skipping in cros_ec_pwrmon_notify() when queued_during_suspend is a way
> >     to handle the suspend/resume case.
> >
> > - [Medium] iio: adc: cros_ec_pwrmon: PWRMON MKBP events trigger spurious
> >   wakeups
> >   - Avoid treating EC_MKBP_EVENT_PWRMON as a wakeup source.
> >
> > - [Medium] iio: adc: cros_ec_pwrmon: missing PM ops allows latch during
> >   EC suspend
> >   - Stop latching during system suspend.
> >
> > - [Low] iio: adc: cros_ec_pwrmon: timeout race discards complete latch
> >   snapshot
> >   - Check received < st->num_channels instead of !ret, in case the last
> >     event arrives right at the timeout.
> 
> Hi Tzung-Bi and Jonathan,
> 
> Sashiko findings have some relevance, mostly when it comes to
> userspace triggers tied to suspend events, which we don't implement yet,
> but plan to. Since for both of you the driver looks good, should I
> address these findings in a separate follow-up series and apply v4
> as-is, or would you prefer these folded into a v5?
> 
> I was planning to send a dedicated suspend/resume-related follow-up at a
> later date after the initial driver lands. This would keep the initial
> series focused while cleanly covering wakeup filtering,
> queued_during_suspend handling, device PM ops separately, and let us
> test our userspace pre-suspend latch flow end-to-end.

That plan sounds reasonable to me.  I'm fine with addressing these in
follow-up patches.  I'll defer the final call to Jonathan.

Reviewed-by: Tzung-Bi Shih <tzungbi@kernel.org>
