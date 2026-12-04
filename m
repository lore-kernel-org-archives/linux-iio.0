Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374960;
	b=gpd8IuQUsVplkXAfFd0R4YLSuudDi0u7lXtcQBwbHrMUn8QRBGrDWJPMt9KXXhCP1dbE
	 EpciEDvW7KFroXtFyHbKykLPh2PYiNoZvd1BXMQRN45J+oopXGDSSFzalLYmR/QARRJMS
	 jpmCcGlqUNtyNS90gpCd/Zo4v9lHrc3RhkqO/wBLvJqvELiF4X0rSSNwswyDkhpkqRzZR
	 xU4bKBMwKQW8An5N12SLc7FuVSYno/462ehCjCI8BvfiJNNp7w1Bgdq8CEBwsFmf0L6DW
	 vNMeaoAPV6WpyXORAKsotH86B/JqteI0iZpRys5+3R2ydAAB5pOMiIK0YswoHvRHKUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374960;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:In-Reply-To:References:
	 User-Agent:Date:Message-ID:MIME-Version:Content-Type:X-Provags-ID:
	 X-Spam-Flag:UI-OutboundReport;
	bh=Tn63iCKfGtFUTL/3qO+6VNW/gZPPBEQofNIqG/HeWvs=;
	b=IXxL71uPMz0mcVX5R3WHfe/MvLHRUbyKWQV/XPQFyu1y9UdAtQKT7yHaTBwA/Obet7Qz
	 QxNi7iziJZ//DF5XXH16QTJSzR0cp/LfhbYFtAX/kOz3Ea+TEMzfvWpjaFVZ7TNEHfwFp
	 wodANzD1Z/dyTyzUMpbFbY1xRmklZzt6wjJSDIsw1pV97AvYusX1EUDsWZJR6bJ7hG9VB
	 lSlcdpFegO/mFZUZBCA7WDE3wSvZYPlp16JOCHGaO7T23dc/GxvqKlov0rrgMoVqyHXJE
	 5KGAyAl+/4ZfrJ1tOgswyRLCIWeATU/wbUwjach6ZtLgG12MXuGVVLsF0gx1c7GUXWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=henneberg-systemdesign.com;
	spf=pass smtp.mailfrom=henneberg-systemdesign.com;
	dkim=pass header.d=henneberg-systemdesign.com header.i=jh@henneberg-systemdesign.com header.a=rsa-sha256 header.s=s1-ionos header.b=wtNY6TSv;
	arc=none smtp.remote-ip=212.227.126.135
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F1E9606A32D
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 09:02:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F1E9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=henneberg-systemdesign.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=henneberg-systemdesign.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=henneberg-systemdesign.com header.i=jh@henneberg-systemdesign.com header.a=rsa-sha256 header.s=s1-ionos header.b=wtNY6TSv
DKIM2-Signature:  i=1; m=1; t=1796374956;
 mf=PGpoQGhlbm5lYmVyZy1zeXN0ZW1kZXNpZ24uY29tPg==;
 rt=PGxpbnV4LWlpb0B2Z2VyLmtlcm5lbC5vcmc+;
 d=henneberg-systemdesign.com;
 s=s1-ionos:rsa-sha256:P3404hF5MsPI/Vgcx7iN2j/UjE3j
   7nq+NPLLo3ylKGrLTza5KqUWMUOfJyfJDR+bZxQyC6wKdEHtvutmBwR9ghvWK2+EZYRPnQlD/zb
   3Ac7XxW3p36C63+RtH7gYDke30EBpkkzAWM/ZXoARyD+k3vVWzgjUExU+5bdtyJ4kzDETiBY6HN
   835c12LjrXd322oxOI/koUBXDVE77Faa8HdpTJKVIpar+KygJ3QWrahWKFvXExKnGoXI2DUiuRl
   5YQ0FT31Ebd5n/0USp7S/2M7//od5Mh8p4Ls3+B60TxYs0cii87w4bFFtzKISneP3GumbPrHvqu
   /HHZfEgqDZp9NA==;
Message-Instance:  m=1;
 h=sha256:
   eVKzzG3/jOr99sET7TGgzIWv0XuNJeBLYJquyaJJB4s=:
   Tn63iCKfGtFUTL/3qO+6VNW/gZPPBEQofNIqG/HeWvs=,
  sha512:
   pnbOdSLjh43su5AqrjZCVRrhGDbWQk1A/lPdqDA2vLn1F/vk4F2HHw/qHqUG59jodqf8JT10OD9peLbpok3ubQ==:
   S32qz+iRFsywDXn2iSMMBxxbvhpGL6pOJ+DbhhYJwePLIpkQybDQGnDRuijkNKPPUKdeV/8ZbhYBAcjGjfUDNA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=henneberg-systemdesign.com; s=s1-ionos; t=1796374947;
	x=1796979747; i=jh@henneberg-systemdesign.com;
	bh=Tn63iCKfGtFUTL/3qO+6VNW/gZPPBEQofNIqG/HeWvs=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=wtNY6TSvmCGZmvYowS1mLoyQbcUcxkznVD4xioVgEqK86uQZ0KUSkXnJEYw96KK8
	 6ZcVoj+9ddPjxzPWaRLF/iHPAknyk57oeqjGjKa2sCfFmE/EovcUJyxOCPvT4kKac
	 xZEXXZ5PWlhXkfCQrPjMOyCFuhYqciS5TOl5iStx+ao/OIxeywRZAVw+SmTZyn8ns
	 ltcYM+qnegUQiXTrSjTXv6wHHAGc+4bVhlB7IrpZHfvJziULEqXQBEdgASmb5AOdR
	 HPI0fLK4ryCd3xxJ6HrrjoBHostwrIGeNizOQimRvsZV1szhdG1B0pZ+WGotNbX6u
	 4azS34cxYy3S8mzKsg==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue010
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1MT9zD-1y2wgf3Ss3-00RctO; Fri, 04
 Dec 2026 10:02:26 +0100
From: Jochen Henneberg <jh@henneberg-systemdesign.com>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>,  David Lechner
 <dlechner@baylibre.com>,  Nuno =?utf-8?Q?S=C3=A1?= <nuno.sa@analog.com>,
  Andy Shevchenko
 <andy@kernel.org>,  Maoyi Xie <maoyixie.tju@gmail.com>,
  linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: imu: bno555: Fix reset pin operation
In-Reply-To: <axF8DAZgofjAIUnJ@ashevche-desk.local>
References: <20261203104944.17606-1-jh@henneberg-systemdesign.com>
	<axF8DAZgofjAIUnJ@ashevche-desk.local>
User-Agent: mu4e 1.14.4; emacs 31.1
Date: Fri, 04 Dec 2026 10:02:24 +0100
Message-ID: <87y0a5s9jz.fsf@henneberg-systemdesign.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-Provags-ID: V03:K1:LpwFWO61C7pNAD0T5KC6K1BdSSVt7Xh05FWPMkBR3/ZO2wm3xKE
 m21U33F3H60p+ujXJW42nih09RKXHwcKuJW1OASB3mVTX83r/QVxHnQLu2Qzq3ZuCTvS9o8
 ahaE0fVgJKiHP1s+2Yh3eKzyVL3Ye8TG9xV4O6NRfc0kbM53MxBtDGoE1wbkcbSC2tKgDBZ
 aj0+DdDlyMPu/AHKa55cw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:rjkGyqjBQoE=;Kgd9BfQ6TsTXz+Q0w4V1fUjSh+/
 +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

Andy Shevchenko <andriy.shevchenko@intel.com> writes:

> On Thu, Dec 03, 2026 at 11:49:43AM +0100, Jochen Henneberg wrote:
>> The reset input is low-active and this is how the dt bindinds example
>> configures it. However, the driver code treats it as high-active
>> because the gpio functions set the logical state not the physical
>> state.
>
> Please, just convert this to use reset-gpio driver and reset APIs.
> It will be better and might allow shared signals in the future
> (if ever required).

Just pushed v2 with the reset controller but after thinking about this
again it raised a question. The Kconfig does not enable
RESET_CONTROLLER, however, the fallback function if the reset subsystem
is not enabled returns ENOTSUPP which in case of this driver would cause
a probe error. Is this intended even though the reset is optional? Or
would it be better to select RESET_CONTROLLER from Kconfig? But then, in
case RESET_GPIO is not selected it will silently fail to setup the reset
controller because that does not cause an error (GPIO lookup does simply
not happen). This could also be confusing if everything looks good from
the device tree and no errors but no reset available.

I'm a bit confused here. Sorry that I have send the patch update before
asking the question but that came to my mind right after sending.
