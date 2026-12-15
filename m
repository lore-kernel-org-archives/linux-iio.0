Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363264;
	b=C4DyzTUChJYxhxvkxwiP1eqe/sb9C2LkYpnvz7WmzrtANJF2DEhoYcWXq0EGbK+/QvEN
	 Kxw6CHCt7nfnH0lxNWm607G+suKZ8E+tzTu1il1bLFjEDBes6J41sOJ7hxVeys4cK1/G5
	 ssUecjyAcNFfrJqNvaZLg9JxuUvLVKuO57oPcwGaEaKsBBPZzdbMy+Jxc6VRuJcO3dmCI
	 I0EKF0M3fE/bqIBPziopuEKEr9xbRbj4j8q/84UgtNGPZHo1IoeeMRO1nyQNUH64aXegI
	 OLHK5aUVO1TGIC7xSBxv8maig4W5+qg80E33fg/b+AOsNoh0o1eTgMDQnP5GQeZwuYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363264;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RnKcbdghYdYBAWTF5FSlo8/TNOkLNBBsOHPBbgx4bE8=;
	b=s4cKu5RSc2kklK//cFtdo6qY6ivbmLlulZAo5Tq/jw1dZJkOCrIPMwdHfu3zZWMjXpse
	 B3iOmQW4R79g7heYwOqILJv5P4Prns0kisQ8ILEEnOcIEkbm6y29zd2nWyIgV4dEhrbqG
	 SpCWKwZScWIMKgHgZJVLiXwki9HCNHEaMD49z2hIrabisAOVhqoLPf8/JKFO5kyEfzgsv
	 qMkOm59MqOojaIR3qT09KWBRJwQ6vuOP+8Rxei98USsvpPpbRHZoB5qFBiuMlzkY62A9u
	 reX0iOcMygNLQjWPRSboCtmC4f4VfSEPkGOfnmYB8aiesznIt6dmgmwGyUBT/MfIZ/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VcJqsKfm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D02EE606A31D
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 19:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VcJqsKfm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63E6F1F01564;
	Tue, 15 Dec 2026 19:34:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363264;
	bh=RnKcbdghYdYBAWTF5FSlo8/TNOkLNBBsOHPBbgx4bE8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=VcJqsKfma3CqQYJbN3rBTRv/5LLKz8nDeOtMCsPERdVI/i29o7TCqlC/aC7weFRFE
	 rzSwbbi3GhjtxALjgMWeCtV8n5Wl0+/l2qCQ4ttYXAqJP5wm+wvOJgTBj+pouXMubp
	 0t3DA8yxEkodCJrjcJ1cu2OMnjl5CpMXBEFKFA+7+DQqX8wijhPjK8MbHEMoMekKle
	 8ouj0vzEvDkQtN6Icb+ex2CA35A6hZspybe2pxEDf2+ei0PEWY8PGUcu8+aK9Wj3+O
	 bc5hVxClICPUQBvaCz994zI+h35QLV+FdGCn7hu9K8U4I5h+BR/WqyrpS0NRMng6za
	 U3roxBdZoU9sw==
Date: Tue, 15 Dec 2026 19:34:18 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Jochen Henneberg <jh@henneberg-systemdesign.com>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>, Arnav Kapoor
 <kapoorarnav43@gmail.com>, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>, Maoyi Xie <maoyixie.tju@gmail.com>,
 Andrea Merello <andrea.merello@iit.it>, linux-iio@vger.kernel.org
Subject: Re: [PATCH v3] iio: imu: bno055: Fix reset pin operation
Message-ID: <20261215193418.0e880618@jic23-hlaptop>
In-Reply-To: <87wlpl9eu7.fsf@henneberg-systemdesign.com>
References: <20261207065522.3946-1-jh@henneberg-systemdesign.com>
	<axbTkNlLv729mtIc@ashevche-desk.local>
	<87wlpl9eu7.fsf@henneberg-systemdesign.com>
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

On Mon, 07 Dec 2026 18:32:16 +0100
Jochen Henneberg <jh@henneberg-systemdesign.com> wrote:

> Andy Shevchenko <andriy.shevchenko@intel.com> writes:
> 
> > On Mon, Dec 07, 2026 at 07:55:21AM +0100, Jochen Henneberg wrote:  
> >> The reset input is low-active and this is how the dt bindings example
> >> configures it. However, the driver code treats it as high-active
> >> because the gpio functions set the logical state not the physical
> >> state.
> >> 
> >> Instead of using the gpio the driver now probes for a reset controller
> >> which allows using shared resets. The driver also probes for a reset
> >> gpio if CONFIG_RESET_GPIO is enabled.
> >> 
> >> Be aware that old devicetree workarounds using active-high
> >> configuration for the reset gpio will not work anymore.  
> >
> > ...
> >  
> >> +	if (priv->reset) {
> >> +		reset_control_assert(priv->reset);
> >>  		usleep_range(5000, 10000);
> >> -		gpiod_set_value_cansleep(priv->reset_gpio, 1);
> >> +		reset_control_deassert(priv->reset);  
> >
> > With reset APIs in place do we still need those delays?  
> 
> As far as I can see the reset-gpio driver does not care about delays. I
> didn't check the delays against the datasheet since I was expecting that
> those are good (and they work for me though they seem quite long,
> especially the wait time after deassert). But I think they are needed
> unless we somehow differentiate between reset-gpio and 'real' reset
> controllers.
> 

There is one dts for this driver in tree but given it doesn't
provide the reset pin, nothing to update.

Applied to the fixes-togreg branch of iio.git.

Hopefully no one is relying on the broken behaviour.


Thanks,

Jonathan
