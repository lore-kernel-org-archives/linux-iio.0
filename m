Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377762;
	b=cAiAhGz3MJnkKnCzcoORDagtHYhoZaT6+ZKr+Epltkw2Tojqf3dOtNGRHtHp3hiNvuXy
	 C09eXthZd4OdbG8LRdv2IwlwNQ136/AuGDdjFD7MFR1nNqiT8TxRb5ApGwzJLKvH739XA
	 cfYBCSwzVCuhXRfF6TNzQwB+VEWIX9QDeIScO4japAiQPU6qUjWZwfTza4v+ZvL9Yr2ON
	 +k1HQjh3cC8fg/5WTCtDdsd/Qf9bXHmiwilB/T1IsB2C+f0Uy3LKbmzuNZ2EIkOlb+Fe8
	 npb57rSdQ+ufyQoW786hnCEFD8XG5Vb+iBFpUWJhU9ximx/Ym3A7jE8Yb5+sVUJ12bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377762;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=sLbsdzIYupXqBerViyh3W2ZM12QwVuAGnuUvqzWFa/0=;
	b=GVE8TtaA0xbQpfPE5sm3Q8l2dwdwFyauW5wGp18ADHrXOmCporbZfPonq2pzObrXcTbe
	 SmeIqQcdpqqnwoW3WLKA+94WRpFRgKRyW21SP7Xr0PoJfXUDr87+JPf1extUso6/Hawgh
	 wI2DWbxSFjOYbJ16Si122N7EYthPxulOw51HCXXHdfDXu4s9Z0j4I+ZHLVigA/yPs9Ehy
	 1qhZwBL5Ad/jolKzrAwv56ZK0PwLHYPXcsOxSnQGSs90peUQ6073RwDfvtlUZsRObogBl
	 ZSSK1HThXgVF/0AU5Es4YcbcLJUK8zap5PntUPtHnoRLIdrRqmoOKsG7O6RaSyOSORQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IyH6gERG;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19480606A32C;
	Fri,  4 Dec 2026 09:49:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19480606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IyH6gERG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796377763; x=1827913763;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=sLbsdzIYupXqBerViyh3W2ZM12QwVuAGnuUvqzWFa/0=;
  b=IyH6gERGRjrzW0B5sJYdfK4DtC9KUFZBn5W7UrFYNHIBfJzgXq11EwEF
   cIF+vnFome4qf5Sri8Qng+aV+2/AIEKSq9tttbLJmywvFxq7v6+UT1VGY
   /V9c20gYnHf2OHBd6Nap1T8wU/65WFqtqrT3HYAqKGpyD1nl1dUSytTpL
   cxIa+rv16xknu9/pLoCzEeU6eNdaKPBj75XX7KojWJGpEq6fCsZQH/IvH
   1i3PFRb7Vf12lArmvtB3nv3QAO2chjacqd37Qo8id+15xhHeggHUaHodb
   /QRFs/T1Km7cdHsFFqfygXGozCJ0mPlb0INRUklr15gDhAuJLD/V3Hvmh
   A==;
X-CSE-ConnectionGUID: 9/qleb7pRxK5zpQDkOH64Q==
X-CSE-MsgGUID: PCOFlI0/TIKAbdc4NszrvA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5255970"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5255970"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 01:49:22 -0800
X-CSE-ConnectionGUID: hcr5jN3vTKSSeNmQycSgSA==
X-CSE-MsgGUID: bt0u9LeMTOuLPAgRIZhTZw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14200878"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 01:49:19 -0800
Date: Fri, 4 Dec 2026 11:49:17 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: NanamiKite <nanami@yosoro.hk>
Cc: Jonathan Cameron <jic23@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v1 2/2] iio: imu: Add driver for QST QMI8658C
Message-ID: <axKMnSvgykw7nF9s@ashevche-desk.local>
References: <20261204085504.184447-1-nanami@yosoro.hk>
 <tencent_9200994207A2F601959504D19340EC540707@qq.com>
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
In-Reply-To: <tencent_9200994207A2F601959504D19340EC540707@qq.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 04:55:04PM +0800, NanamiKite wrote:
> Add an I2C IIO driver for the QST QMI8658C 6-axis IMU, supporting
> 3-axis accelerometer, 3-axis gyroscope, and die temperature reads, along
> with scale, 6DOF ODR configuration, and mount-matrix.

There are some mistakes people do for the last half a year for IIO drivers.
Check the mailing list archives and act accordingly.

In general code looks okay as for the first version.

-- 
With Best Regards,
Andy Shevchenko


