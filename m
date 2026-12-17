Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797482975;
	b=5EwXorYMTZh62HlWLA82SYYXIScB3is0YxBzl/6/Ec4RzJRB9s06n1/N9OSyJhSMsVij
	 vEG53irF/laynjVGr35gKXMAP9v9oVE8jASURgNV2rYZrSNahWYCIKTbavup/k+SUONDV
	 751qQ9moSu4FDk35P6PzLCLLDTyPCkhDAD8iqZoljx3W1g/I3PdmZj5hBPIsq8erPeUER
	 IbeBIwxqaiZ5fO44KDfHDtYQ1sn9bxHvrmGfY78Gc4ppLrU2zGjPQmIXoLYTTl8qCyyVO
	 4h8q1kQIWmPjQEgCGZScg/U8nikceNEDA/fzYpqygMyl01su8rkH/OosKuDfqzWtogA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3AMQZqpY7lKSOmHEyhq2QILmp0ym4Zkg5P8R3JKmhUw=;
	b=XKkFMjTTMLjcQxVt96t2AZbzdzx+CysaKhXyFSoDkY0GslZ++raRHwlpCvHae1JZQhdy
	 ykuoiKwzEMCVCEu0KMFBJUKHwoRa9eV7ipMD0JhRqi0DFOdGaaADLfYlhoPz47sBL+Y2U
	 frcXtv00tZwNf74aMZfveoEOOALPy2v89RRF5u+CVP2XefDrY15+KL1c47QnZfIztn7Bq
	 mB/moXkebIT9a7e2PlyJ8ZuvwzOjKIycbLuNf99xC7Z6/s/mtT9k5dCjJho5c3XwsHkFw
	 8V/9Mn+Ox7kDlMrNMh9KA4LvFeuvijRh40Hq2bBB6nRv6RdBKUi7hB3JH7pUExRnbOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRYRjD+U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31CA6606A31D
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 04:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31CA6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRYRjD+U
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-680b4095ddaso346459d50.0
        for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 20:49:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797482974; cv=none;
        d=google.com; s=arc-20260327;
        b=jaK2TtxGys5XIGIWiM9tJrU0ldS36lFcNrUOGDjdHCrWFPcYqOQxzS3Cf6/GzF5BEV
         UhTcMFlLJxf2VugDymRgxDC5iJg0IwE44egsMvP93qoxGvk2VA6Yjkz/yvjQJnfvHgRd
         N6BqIufyUplbFCme6ZMtVP2s2c+Jf9jruP927cftjQ4ybpw85b/SCLmJfIy6Yhpw/n9g
         YgzvH4mi8vKAx2Fc5DMrn691AzPysn9B2y/KYjayQuPNV9nTSdOqKXM3KuUhrYKEDFxT
         dj4Ecvf8GEkzWmu1XaFeaomHBUAUdIMZxHCJJQ2Z9rl8mqAhD3X9VLS456MG6oOpsdoM
         VUoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3AMQZqpY7lKSOmHEyhq2QILmp0ym4Zkg5P8R3JKmhUw=;
        fh=7CIQ5wJLnF0gN1VX7Dog2OnhlTn7DFKUWpMVo5lYjUo=;
        b=TsxBSffftYdMWT+eLu+UvBD/FuHFPjLLYO4ykxxPYfeg3NOIU35ieQyJPT4VZ6/pzI
         UlaXWnTNqFSskmo1TOHpPBvLBA9rmU58vVHl6U15X5dgR2GNaB9O9an7AP2ywvzqxnWV
         4hlZU6n7qyQcaosGFJeQceMF0Qwmajpp+tW3vzHe1ftxCti+cckDxHvyBkTFo20vfrsC
         zk4AYVsFrwt0xZ5SW2eMWErORyhFh2uDEwsyL2v66gfQeJN7il6bqxid3s71UNbpp2Cb
         3jnUhl3Tn64LJM2rq95orw1WiSHl+Eh/8a84xsZmkbk1bCkef8FJ3SJaFozLqJm/ex3O
         qigg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797482974; x=1798087774; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3AMQZqpY7lKSOmHEyhq2QILmp0ym4Zkg5P8R3JKmhUw=;
        b=SRYRjD+Uws1VUpvUWM2zRvmpPt79N0IuZzsy5VcO5PXUn9ut1NHDbZ6J/q+RA4coZa
         3vFKoatvfJY4tOgMd/7/9JbAfJ+f/NWbfl+juNOLvYt3hskykuQ0sgzHI7pQSGuJTnSo
         M7PyXQ+D7bTh9ciGCKJSjzsTHNShDGtIlFQ42YV4YlLoJAGYNt8xQx8L7T/5vV9LFN2I
         TkJdikK22BlNTh+QZa5agnJ007i4Ofp0hELsmDTUtZwORCaEA93y+wRhNS68cjMeAe8m
         LhMLG/ijw572lZbTtU6kGjhc/huYoo7SFJcA/IZoDUBytrydtJkRSyBJXQJe0mBB9kUw
         eBeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482974; x=1798087774;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3AMQZqpY7lKSOmHEyhq2QILmp0ym4Zkg5P8R3JKmhUw=;
        b=n/FVzGYnKSJ1aErAeSQSNBbF5jBWZGpmf7CpK9fXgUywtfgtSsoT5wFixydI1kTP4m
         jhHzDQ5MwLN+oSrBw64Vv2B6U08ZC+Uoc+Q9k2DXT7He5oikZBZKiC8B7CIfYnLQOGgt
         t3U4+Yi5GLjyv9gdvf0/wQ2DLICHQzMyHYwKDmtuO81AjtcNTaA8xULjXtElYkM/42OL
         OJ6JF/BXf10eVKKhd5T+2236ILoMDBUDiN0SL64O8WpuUguOWr1LQgm7uIVbRSCMMaH5
         8CitcE6DkfHIriN8Ly7/XwGTbG85Zf3tQUUfGhhOcuUHqQQ0PthhINurqngHDewSJyJj
         Ue6A==
X-Forwarded-Encrypted: i=1; AL+hErE1dakJRo7td2LygPnPLpCUi9inezLUY+kvS4znukPtypC+ARxNFfymoYOxR4RY0jhdj3Q0v2QUCJY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6IqA3T65BZ5KCQu68Xma0vF6sxSr6uboyT0WZ0X6LYe6Eeb78
	mUN+YjrDyX6NYRZBJ5ij5M4tdE3iY7+i9fU68KY4fWY2OCGbTiCwVpjJQyf2+rVDr1AAtaArFg2
	IZ6CGe8GeLio61N0xObUAqPnHTk3RWs8=
X-Gm-Gg: AZFdTZeb40S6+GHp6jzNhBEzx0l68MuLUSgRL8uL2Oe0yoLsNFezERE0bcaNXNRDtfp
	BesdJtXuyyBtsDwPK9NnegtQdbtyPZKyP0vFS8YMs2hul3wV6DISccv1wqHWRkc6MTceqmEVw34
	6FwHFk7lT/vUMU6/tOtJ7jhv7wvnSqrNc/UFn52izbSZ/6iEJ+k/RCq7D0yVM5zOdvcyZtpV2Qt
	pCq4qhRzDvj7TI3RE/pAGuuSGurBmzujNyOjYiSjEiODCsLodESiptEkjMsLB82I4R5DQXkuxbF
	/oUaU2QqpgNC+/rypPhxWPGt/jnWn9cmAZ7VzmpQtxYQmY8VG5wc4COnhLy+OXfVwFt2eOGsTZI
	RSIHK7Ea15c1Hhp4UGfzaGNvkfBPUaXLkEmNMvQXQUk2+cz+bSNl0A+4A4DZckn0NPaZg2y5Q+C
	hdTp5uGUwQ9jeaTqD93i8bJUqlybrtP6n+akW3TBrsRcAmIEAI
X-Received: by 2002:a05:690e:4846:b0:67d:bff8:c40f with SMTP id
 956f58d0204a3-680bd5abb74mr162512d50.24.1797482974228; Wed, 16 Dec 2026
 20:49:34 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214145256.196744-1-punnaysharma805@gmail.com>
 <20261214145256.196744-4-punnaysharma805@gmail.com> <ayA3nEYZBJBQ5KHE@ashevche-desk.local>
In-Reply-To: <ayA3nEYZBJBQ5KHE@ashevche-desk.local>
From: Punnay Sharma <punnaysharma805@gmail.com>
Date: Thu, 17 Dec 2026 10:19:22 +0530
X-Gm-Features: Aa3M54oE2Lgk2ZJ4ds-c0GCPB3gmiGf9bsw9rZKHzLLMLuvpKMRseVNTv_E9fpU
Message-ID: <CANw-i3ns9P2OrwH2+0bQ1CGaJ9QJ_HS0dwWgWs+u3JbeFteyTQ@mail.gmail.com>
Subject: Re: [PATCH v4 3/8] staging: iio: impedance-analyzer: ad5933: fix
 settling cycles readback
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Michael Hennerich <Michael.Hennerich@analog.com>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-iio@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux@analog.com, 
	Marcelo Schmitt <marcelo.schmitt1@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 14, 2026 at 08:38:20PM +0200, Andy Shevchenko wrote:
> > + } else {
> > + st->settling_cycles = val;
>
> It's better to treat this along with the above pattern as I said before.
>
> st->settling_cycles = round_down(val, 1);
> val = (val >> 0) | (0 << 9);
>
> This will justify the change in the last patch better.

 I'll implement it exactly like that in v5, and patch 4 will just follow it.
