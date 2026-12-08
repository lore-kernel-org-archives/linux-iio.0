Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744005;
	b=uGfO1WMXeC4mcuyVXPWA2vSqDrAqk+A981Kz7I1JEmMZV9ULFZwQ7CO2dfs/p+iyzWH5
	 u509Hi/ofc68kqJ7Gk8w1Krd7j9D+Et8GkL2ToXBY2e6jk9Ow+7sX89owkAUvLSxPXNmt
	 UiQ3vZ4sc/Nt5rL2ncjfG4NOrgIsUQN1MyZVaipJv8E1MHWVjjebzg1g+dqQ7oWlbWviY
	 1bXMK72pX6vzfjtG/Dx3j65jguo0QhHxaOaMVpQYq7GtAnM+o3JGl0pAC4gfFk4CFtHy6
	 vMErgRIKNJsYexmxMVKtOxvqOpBFeCOBpvHiReLr1uN6HfqDeGINEhdCN8452Bd+XSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744005;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=g2I5Yug6XRs0Nqwx2WkdebmzkpWJg8HJywTOAw+RDOk=;
	b=y42bHIoP+VJXrpK2eLNw7Nq1SrXsuQkPmAm0uJCufEKkB4Is9w4y/11Divsi+B88Ui8D
	 fyyhW3F1fEknWvQrqGpOYOwbODqouzQ1qZAHl4uPPYL7Mz6G4bn9F8pSLtI/9vSxCE3zo
	 JphFfdRoRbHWhM7KsMyLAaKsAzRLdLP/kh6PfSER8hrok/SEFskvAFcG2hkQ5CoS7oM5i
	 xQc4yCbEnNgJ41LIhdIsPvPJNTohdUrDIcSzLLzNySgNaCPuBQyw42tEiKUT2U7KhkIx9
	 r/eM4EQ05M89qyj0jB+f/KvNijydXPYjQk9rL+SaFvNp4JsXibj0KSiZA5cKEX9aGYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="PkXXRK2/";
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16088606A689
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 15:33:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16088606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PkXXRK2/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796744006; x=1828280006;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=g2I5Yug6XRs0Nqwx2WkdebmzkpWJg8HJywTOAw+RDOk=;
  b=PkXXRK2/c8Kt5RNw6Ys2L0US7KrLedsVpcHdrLo+alix1uK4Th8VowA8
   x0kEu1Grk5bG5WufWTESSuEmjWPdLgbsDGhf9H384MTl0RuFNNfFYLc9m
   BA81GzYDBTwtwtsNMAdRR3axViP/VnQNz9SUm0NthrZUR4ham0QxiareF
   pQaEBIc1gcUahMn1NY07zEPrdLXe6UAhv/vUQny2lXFqdTV7H2tf27emj
   1dMJXSthatykLRwKVxwyF9dxsoh2ct4eBCbCCs6V5K+dk8gVCUEubXdHz
   jY/9Tl3FK9v+jMdDcMLYxrYWBUiJ/2ixUvx6i209tQq8bFL0VwOzHUDjC
   Q==;
X-CSE-ConnectionGUID: NAk0I44vRzuvRSW3bhLViQ==
X-CSE-MsgGUID: b5SIzmtlSRWnWPUTvzDWhQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5546050"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5546050"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 07:33:25 -0800
X-CSE-ConnectionGUID: Ou2TPjMhRP21CGUH52A1aw==
X-CSE-MsgGUID: sWmni81oQqeZy4aB68WJjA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15046933"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.199])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 07:33:22 -0800
Date: Tue, 8 Dec 2026 17:33:19 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Siratul Islam <sirat.kernel@gmail.com>
Cc: hexin@hexin.host, linux-iio@vger.kernel.org,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>
Subject: Re: [PATCH] iio: accel: stk8ba50: support mount matrix
Message-ID: <axgjP53fdtOivsu0@ashevche-desk.local>
References: <20261208-stk8ba50-mm-v1-1-ef47302f3c0c@hexin.host>
 <axfCttxe1PJyTLWr@ashevche-desk.local>
 <454BB14D-6331-47E9-AFBB-AA3F6982A02D@gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <454BB14D-6331-47E9-AFBB-AA3F6982A02D@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 08, 2026 at 07:49:17PM +0600, Siratul Islam wrote:
> > On Dec 8, 2026, at 2:41 PM, Andy Shevchenko <andriy.shevchenko@intel.com> wrote:
> > On Tue, Dec 08, 2026 at 10:42:19AM +0800, He Xin via B4 Relay wrote:

...

> >> + if (!iio_read_acpi_mount_matrix(&client->dev, &data->orientation, "ROTM")) {
> >> + ret = iio_read_mount_matrix(&client->dev, &data->orientation);
> >> + if (ret)
> >> + return ret;
> >> + }
> > 
> > If you need a new version, you can simplify this by
> > 
> > struct device *dev = &client->dev;
> > ...
> > if (!iio_read_acpi_mount_matrix(dev, &data->orientation, "ROTM")) {
> > ret = iio_read_mount_matrix(dev, &data->orientation);
> > if (ret)
> > return ret;
> > }
> > 
> > In this case it will satisfy 80 character limit per line.
> This caught my eyes too but noticed that &client->dev; is referenced many
> times following, mostly dev_err, and if we are touching dev_errs anyway, we
> can convert them to dev_err_probe too.  So maybe another patch?

Definitely, but that cleanup can be done later on.

-- 
With Best Regards,
Andy Shevchenko


