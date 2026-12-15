Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341843;
	b=PTcx9HBizhmj90pQ2XCUG22wSIGbTY2hm5Ojg561wjHNWkvYerJyt9WjXANnpL8woUZP
	 czwenITyO7FKtjG3Nb2R8ER97/jeFzDke+X+eRp8Whr9ZGni1zMzNN5O7q36VpYHHtWXt
	 niAEDFkTp1mL2+g+uKwXFMkF/fuP4j2umBv7c1E1npeQyIgu0p+arnKFuojQQBeYYebSu
	 oSlGnMG+odA6Yo3iUCuBXQ3qBO8h7DX1diVTGdAaeA3JVhvly2/UUKQMJbWtZT2QCz0nI
	 hN170t7U1ddE2O0BEVnhHzXs34Y+9riA8DbopEZyFx6TPRqWvxCe2GMA185Ogfy9WHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341843;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=bdeFKvupc7t6nNNQeD9wYlXBZVRtNbK0excWSXnzwjw=;
	b=FqjMIwN/PdSTHIvkETv4wAJtKn6ytypPw9KCaNLnfn1Wh5jsIwSjjs9Dwe1MlsvXQgjg
	 FtYDF43wcRvC5jpYBz2c/R0wdjVLMuovLz46GHUiTBnfjPvtbIXEX7PEJLXqzS1GsUOxo
	 p59reFMSB3QmZHsDGBoa4JfbLaEZjcwDrHtyDpbF5exXQT/v6srcB/1dhckBVpjkkhipz
	 Pwj8nEZd33rdQ1BUZDMPUbrR1uScj5vNBMWF9iw3cHSng303Px7/3d3c3urlzyg6dL6mN
	 3Wz7mDSVW0pf2SmTK105m+Kul8jlus5qsjcTbeIroOArHNvv9uBjrADDwxqHywwjsZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NSW8LEKy;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B785E606A31F;
	Tue, 15 Dec 2026 13:37:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B785E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NSW8LEKy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797341842; x=1828877842;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=bdeFKvupc7t6nNNQeD9wYlXBZVRtNbK0excWSXnzwjw=;
  b=NSW8LEKyaLSqlyQQnXrI2P56/waWjXwh8Z1G876W+L4jFos5d42t87Z9
   XGPKuKDLEkfvdEEW1caJ+p+rGzo0sbQn5kRcANQMxJ2eZNEZ44w4dK2aK
   aRU63yKZ9zAmk90TtT8B4y5pLKB9lhIOa9NYNyq9eGgFHtIIid/PBtkLB
   A2cHDd8YuMjfxk2PCHAFpmWDhzu5YX9ufjaplvcHZnoACkOu5nv7hLK6i
   B0jHloOdole7HSHNDtUFrQ9gVJxQtVx3ELtQmw/6uVwvgdcWIYbefb9DR
   KxM3xJPMtrCrCMVS6v1i88CtQzpjECnEbVZ5ZZz81+LdKrjpXgnK2DWr4
   A==;
X-CSE-ConnectionGUID: 1f/KHVkFToqaJUqH/bd6qA==
X-CSE-MsgGUID: Az+pGn70TM6KNrXScbPn/A==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6393861"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6393861"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 05:37:22 -0800
X-CSE-ConnectionGUID: 0u2TcvocR0G3AB2HnfwtMg==
X-CSE-MsgGUID: uqyE7QOkQBGVCdpOiLQnEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17252490"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 05:37:19 -0800
Date: Tue, 15 Dec 2026 15:37:17 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Ashmit Kumar <work.ashmitkumar@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Dan Carpenter <error27@gmail.com>, Mark Brown <broonie@kernel.org>,
	linux@analog.com, linux-iio@vger.kernel.org,
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] staging: iio: addac: adt7316-spi: Fix DMA-unsafe
 SPI transfers
Message-ID: <ayFCjVtUqUwAv2_a@ashevche-desk.local>
References: <20261212120144.6836-1-work.ashmitkumar@gmail.com>
 <20261215130347.3369-1-work.ashmitkumar@gmail.com>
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
In-Reply-To: <20261215130347.3369-1-work.ashmitkumar@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 15, 2026 at 01:03:44PM +0000, Ashmit Kumar wrote:
> This 2-patch v3 series fixes DMA-unsafe stack-allocated SPI buffers in
> adt7316-spi.c and removes the remaining spi_write_then_read() call in
> favor of a per-device DMA-safe buffer.

Can the driver be converted to use regmap APIs (SPI and I2C)?

-- 
With Best Regards,
Andy Shevchenko


