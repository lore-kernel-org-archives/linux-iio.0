Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719291;
	b=JU1TfFT2Sy4XVHMPs4XBjS2VitHYExcuQiGpkPhfiDmdRYSU9sMg0BF1IuDuOEy2K13v
	 j/JNskCz86r75bKRI/T5hxbmv8uYdbwoZ757wM40Xlc36K8lWy41tSsqlU/HAOJ/SeTX3
	 plH9YGfe+DUNaHYSUk7xeFSZwsdllDn7KtxNtemBCcnDae/U39SOrhwyNucGiq938Aq1V
	 BVNjh29nWmbKviYJgTr9sr+RQXs3TMJ778E1Xu7ZNLNe0b1CFEADLN9OTwbFmUMHruGBM
	 u4PzNcSeOsoS+Fgwe0kjLV4kNOwjig9enjyIcSTO2lLXnZqaz4ukcbFRy1FAgGAxphg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719291;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=nC6vIQO0mvaNTaDgIqGP/Gj1Jkw2HpOCowcHzQ6M0bg=;
	b=mCCcfLynhFsQghi22Rxk1woRt++iZjuS/jASYdAf54n2f0/HWDEl+pdSUA5CTbBqJf2h
	 z5K8cTxZV4kQmAa850BC/OrABMRYE9MroOciqv2WgaICoTY5BNbzkpYr/B5aQrS6ut9D6
	 vP7zcuLofTcYRBUk/gRi6nACvdQ0ihEMfy76YRYPyVq6h+y8yI4nboORTNtLZLUf2DdM2
	 jrbS2zIg5sCFayjvfmGWdfZC1q0RNO+zfgfRd3LGWGvz/qbT3CGocErgjgS1XOcmDYnfK
	 7Kc+XBdUckZuhjRexMoER/au9cg/GOOBFUZnJ9FfKp9Hb4AIIOGipNWWyAtIwRT1+iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CgrrlAon;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4CED606A687
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 08:41:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4CED606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CgrrlAon
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796719290; x=1828255290;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=nC6vIQO0mvaNTaDgIqGP/Gj1Jkw2HpOCowcHzQ6M0bg=;
  b=CgrrlAoncyv/VnAP5Sz48TfQ91/imRRPZ9gUcpWVDJ5I8nPFtJ2USl/F
   +MpasKzqg18u0tJ9y1Ehckd2Yp8kFz/gLEKhSeGC3YZ+ieJl8h/r09gvm
   gMaMn+LkRBubBVu99/fVha0HVkuUx+o123tVJwK9dUbzqXBzm3XIUgny2
   1zT7Q84ldyGF8kF+PWg+0akfDXrpBwgkFZhAVO3Q+TRw7IeqkqjuL2uJR
   z4MGjFOB9XMPMb/vXm9ccAx+/VHlU5DNvbYxgADBxe48Snd1pP7/A0pKF
   jwhZb2lNr+CD6v4Cy99eHES5Bcta7rxT91Q2yZf46qPXa3NSAlnSF+wrJ
   A==;
X-CSE-ConnectionGUID: bY97huEERkCsWSfTiIl/7Q==
X-CSE-MsgGUID: Kk7Z43ZXT2mxOlLpPrTFew==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5729445"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5729445"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:41:30 -0800
X-CSE-ConnectionGUID: XrXMTHY8S42xXd+ydV978g==
X-CSE-MsgGUID: aOkUA4pjQAOS3PIVU5hPgQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15442768"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.95])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:41:28 -0800
Date: Tue, 8 Dec 2026 10:41:26 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: hexin@hexin.host
Cc: linux-iio@vger.kernel.org, Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>
Subject: Re: [PATCH] iio: accel: stk8ba50: support mount matrix
Message-ID: <axfCttxe1PJyTLWr@ashevche-desk.local>
References: <20261208-stk8ba50-mm-v1-1-ef47302f3c0c@hexin.host>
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
In-Reply-To: <20261208-stk8ba50-mm-v1-1-ef47302f3c0c@hexin.host>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 08, 2026 at 10:42:19AM +0800, He Xin via B4 Relay wrote:
> 
> The driver ignores the mount matrix described by the firmware, so the
> orientation reported to userspace is wrong whenever the sensor is not
> mounted axis-aligned with the display.
> 
> Read the matrix once the private data is allocated: try the ACPI ROTM
> method first, fall back to the "mount-matrix" property (devicetree, or
> _DSD on ACPI platforms), and expose the result through
> IIO_MOUNT_MATRIX().
> 
> This one is sent on its own because the firmware it is needed for is
> unusual: it describes the orientation in _DSD "mount-matrix" rather than
> implementing a ROTM method, and those tables are part of the board
> firmware, so they cannot be corrected on units that already shipped.
> The hardware is a Phytium D3000M tablet shipped in volume, with an
> STK8BA53 accelerometer behind the STK8BA50 ACPI ID; it is the only
> sensor on that platform that exposes the property.  Newer firmware will
> carry a ROTM method, which the driver then uses without another change.

> The other accelerometer drivers that ignore the property are not part of
> this change; they can follow once the generic handling in the IIO core
> is settled.
> 
> Tested on that tablet, sensor mounted rotated 180 degrees about X:
> without the patch in_accel_mount_matrix is absent, so iio-sensor-proxy
> falls back to a udev/hwdb override; with it the matrix from _DSD is
> reported and the orientation is correct.

These two paragraphs may go to the comment block after '---' line below.
Otherwise LGTM,
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

...

> +	if (!iio_read_acpi_mount_matrix(&client->dev, &data->orientation, "ROTM")) {
> +		ret = iio_read_mount_matrix(&client->dev, &data->orientation);
> +		if (ret)
> +			return ret;
> +	}

If you need a new version, you can simplify this by

	struct device *dev = &client->dev;
	...
	if (!iio_read_acpi_mount_matrix(dev, &data->orientation, "ROTM")) {
		ret = iio_read_mount_matrix(dev, &data->orientation);
		if (ret)
			return ret;
	}

In this case it will satisfy 80 character limit per line.

...

On top of that, we may introduce a helper that does these two at once.

-- 
With Best Regards,
Andy Shevchenko


