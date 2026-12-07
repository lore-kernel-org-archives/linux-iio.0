Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660140;
	b=A9osvx43axprO3oDPmYSsXiV5qFaiR4ZMFcbLu/lthDx0c/EpOua4Re+fS5XVAC2/lUh
	 iDvUCuJVH1OpYPmXZUHL/4r26Y0REJH5+oBmcuAsxBDBu4RQqhXXG4f48DPGliWp49oDM
	 vwv2oC4k0ccOcwIs6yqcoQzv+N8c6iV4ReAQ/RMVH0fKe0r6NuFO9Y9TWSG2ByhKdGP2e
	 iB2pa+EakFcihukp3puvcufi4H3THOAvS/WW1OrWzBL0el7SHz0LXM3TV4lM4sKHhEFIg
	 i24Mj+7V3FxjOv6dMfmJKPgziT4MwfJvnKLIta2q6OymAUFU1ahGKy23VfecXjBWdtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660140;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=BmaA4v6ZG6zOv9YNgWLi/v0HnZDTkTEhrorINztXOzI=;
	b=R2qCiXl1d/vu9YzjmPehmOjufJiuI+xZ1rmFcIQgeE2YfJnhv09VLDDDMKO6gDAk+bud
	 WecswBGBleXGwPrhNfH8PERCkDAGVZGu66zs7fScl3iQNhOWRImnPFmgIrjX2hDyit5Yk
	 IpAycPJ7v7m3M2VKWYiXPW8Zywho5aYnL7Xi4Z1OvOV00sqXYZa8OClciky0hd2sCI2JU
	 wMTvLIXl17Mmll57vUiekmL82PgqHq6K0RaOacWqJnApx90KWXrJGrA1alaYzwAPhbBBr
	 6tDI7550CZH5IarOsxwphD32mulkeZz8TW1GALGJMTx/omxMY6PdjJy23xy751SU12g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Us6B17wB;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4169A606A322;
	Mon,  7 Dec 2026 16:15:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4169A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Us6B17wB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796660141; x=1828196141;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=BmaA4v6ZG6zOv9YNgWLi/v0HnZDTkTEhrorINztXOzI=;
  b=Us6B17wBNfGk3iQumozasDO2SydLTyU487bfzA7lHs+mVyqBKF94c//o
   /omILRKRc+6glt5JadssifsJw7WlbUpP92MCco47zUvtzVYlGkCJbrFpG
   YzPn73OgvMma2grUAyJsE4W+2569qHEDq09ublXDjEsRlSFIVrMElHvwY
   V7VON2OJWEPbk7VdOByzhe602fXS1Gg4IwDdu+Rc/FLaPuk4Jh4pSn2V1
   7ARL5PCx5slKfbvL6ZRw4uMoZcWd6p2bvYGdM65ckm9k2PDd0GBS9RpuL
   qcchXVZBhW+ucTu5runsYKIoWtA9IuDtYuuaCmZLOnVm8YwAVJ2/kMFNl
   Q==;
X-CSE-ConnectionGUID: iuZoNk+EQy+OvmPcHC6a/A==
X-CSE-MsgGUID: zYGr3mjtTEuCg3W+lRL+lw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5652596"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5652596"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 08:15:40 -0800
X-CSE-ConnectionGUID: ZTAlwGIeQnG2qd0ES4eCOA==
X-CSE-MsgGUID: TUBLkXLiR16CNbGFq7okXg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14792180"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 08:15:37 -0800
Date: Mon, 7 Dec 2026 18:15:34 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Matti Vaittinen <mazziesaccount@gmail.com>
Cc: Robert IJtsma <robertijtsma@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 2/2] iio: light: add ams OSRAM TCS3430 XYZ and ambient
 light sensor driver
Message-ID: <axbbpqhi7GNlwPtV@ashevche-desk.local>
References: <20261206-iio-tcs3430-v5-0-2b7a3318913a@gmail.com>
 <20261206-iio-tcs3430-v5-2-2b7a3318913a@gmail.com>
 <axafvRaD8vIEnxzP@ashevche-desk.local>
 <CAPcTEm_dZjWEw_Eroc4sZBNR-869EEyi5TvQe_65otrZv2pX=g@mail.gmail.com>
 <3f531a2a-2a8d-401c-9bc2-a277bdac6da2@gmail.com>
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
In-Reply-To: <3f531a2a-2a8d-401c-9bc2-a277bdac6da2@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 03:32:08PM +0200, Matti Vaittinen wrote:
> On 07/12/2026 15:18, Robert IJtsma wrote:
> > On Mon, Dec 07, 2026 at 01:59:57PM +0200, Andy Shevchenko wrote:

...

> > > > +	ret = iio_gts_find_new_gain_by_gain_time_min(gts, prev_gain,
> > > > +						     prev_time, val2,
> > > > +						     &new_gain, &gain_in_range);
> > > > +	if (ret)
> > > > +		return ret;
> > > > +	if (!gain_in_range)
> > > > +		dev_dbg(dev, "optimal gain out of range for integration time %d\n", val2);
> > > 
> > > Why is it not a problem? new_gain is still supplied below...
> > 
> > When the ideal gain needed to keep the scale constant at a longer
> > integration time falls below 1x, iio_gts_find_new_gain_by_gain_time_min()
> > sets gain_in_range = false and clamps new_gain to the minimum supported
> > hardware gain (1x) so the integration-time change still succeeds without
> > saturating. I'll add a brief comment and clarify the dev_dbg() message in
> > v6 (and move 'i' into the for-loop header in probe).
> 
> I think you're using this API for the exact purpose it was written for. I
> see this exactly same usage pattern in all drivers using it. I don't think
> there is anything exceptional here. Hence, I am not sure it warrants a
> comment. (Not against one though, assuming people see it worthy. It's just a
> bit 'meh' to me, if we end up replicating the same comment in all drivers
> using this API. Especially so, because it seems to me this is the sole
> purpose it exists.)

Means that API is not ideal. Or this debug message is confusing and should not
be put in the first place.

Taking your comment, Matti, I tend to suggest dropping the debug message
altogether. If we ever need that, the GTS APIs should do that for all users
(if it's considered helpful).

-- 
With Best Regards,
Andy Shevchenko


