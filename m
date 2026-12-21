Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797828442;
	b=qSU3LUrnEkRyabxmTWV145Z/wl8P12YQ3gDMowx75P5duktDjiLOYkQCwZ3abuUMXknP
	 nD3VPUCE7UWniW9WB7L+nLlrrIAHOqButqBCddLhaxV0S684PluQBuij0b+1gJ5mOoTSD
	 1Iz78IkuIVeIX0sHp1xwOGCOQlJmdTg4QZ1d1Zrtp5h6DLl7tVT6BTJbXU+UXux3jcCx0
	 GcMfDp1hQjshqIzB0nI5rlySPTU1YaTM/yI79mddzRC7uCshCdyUQwV23C1sR+38uwPB1
	 4S/SIYP8D/eCf1cP4JzxGFYT2hqlgzLl38fYfFh4selNk91Sd2ELsPeBH9lAPwXHnSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797828442;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=BzWPyZDOS0zSIS3tNaXRfeNJdmrlPSdrC9hgETglbGc=;
	b=yat5taKUj8Lpl8DKYtXTqbZOSArF32ILylzf8ANjh6jy9XnJwTEC7h01WTVPB2i13QjR
	 nUN5Jz1eulZsTcYeJqmjyEhj+jGxxk8x4BPWmKYRerURWpvqVi7kytCLi1adsntLQIxRl
	 neyJShXxVmSAFR3k7o6DFSwqZsbdp9y/Vys2qV0oHKYEkuDszyZ3jEr3/yexzV/YXZlx8
	 bXklaRUMZjksWWSeZxwxriKuvo8akE+Ulxenvjrc8MeOO487Rehhmho48MpMn7IZME9ci
	 DTPu05zi5I/hMrKjake7Tqb4MovPtjetGSUavz2Pz45600OY2EEXc6S1/cM2f5Xvk8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yosoro.hk;
	spf=none smtp.mailfrom=yosoro.hk;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="V4jlqQ/h";
	arc=none smtp.remote-ip=203.205.221.233
Received: from out203-205-221-233.mail.qq.com (out203-205-221-233.mail.qq.com [203.205.221.233])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5632F606A31A;
	Mon, 21 Dec 2026 04:47:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5632F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yosoro.hk
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=yosoro.hk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=V4jlqQ/h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797828431; bh=BzWPyZDOS0zSIS3tNaXRfeNJdmrlPSdrC9hgETglbGc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V4jlqQ/hIivzWHqLiHe43puQIdrreVYKohTrzfKaLqFmHGhslIrzDrImwog4WJA07
	 KVVW9xd4dVmuEIUzAj+/kTKZx1d5anprbzz1siKZX/g1Brr1r5neLZZGKcCG+A/Q0L
	 hs7LPJCyU7F/veJMkNYgXLoeS0S5NpmMbSI3W04Q=
Received: from [192.168.123.32] ([122.191.224.171])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id BC7B7EDF; Mon, 21 Dec 2026 12:47:07 +0800
X-QQ-mid: xmsmtpt1797828427tviow43fe
Message-ID: <tencent_43005F8584444803672B71A2A381CCA95508@qq.com>
X-QQ-XMAILINFO: OZMlMiGBv3y9S9rseb1ZnZG75YdNO0vnESb5Rt/WUmgcpsuMn2iCaoS8/kG58B
	 pDk12O1W24XvxE4SK5xKNRA6n8ZV+fzhR8SFxDOdWJpGYXaugzlwnnZHBG0Imw0l8VEU03PaHa8V
	 l5mU4gooWeQlMHOUK/aSDVPTeO6Re8w6bgCSxGoWD6zACE8oj20rjb90KlPRBP1cHCfUh0eeADZx
	 2eMznGiClnddFTIlb57LGvvn6gaINg8AL0lYw8FMUdBGnZ4tz+7KazIa1j9y0Erd2PgO0qxj6aYH
	 VhIGZtICDB1xjcF49SjXSnqKgdNYnHG/DrE+9RsjOukHEQ0Kjb6FKiDJxKLHhnBQWSOALRhgqAMi
	 IXAJht3DqOVkPWhQyr/i78EEHn6VK7oJ1qcJL3KjYUhS+sqqMQjH1eTvQUXyjhAOjZ6DHglPse4X
	 e2eSvG007a7Jleznklu+vRSFp0TQx0h+KMdi00y+THcWGWAyCDX0GnSkMGMa0RxiZS64s/y/i773
	 H5upz03fkgxq42uJdGNJ22BwMY08H5GFsusoIS0HZ6HSM5H2RWz277xOSRLvWSA5UPM0gFY+rKNU
	 IpkXv0puzGpPLpYgTCbDGt9uODWZ+eLEwbER5niIPXP7QoJLlR2zZsrVoPWrzVGS0vJ2aTBoAGzV
	 O1eiqngzsteuwryjOJU4jDC7d5pVzk3VTAwxNES3akY1WRx8GMeWaDj7/V5dwDRWRrrG1iJYys4v
	 PirI4KuQexBdJS5S4tvbqTfN8GB4r61eMwYeytKeHtvUlaFc+DnUTMq9Cv9voMYvYv1q1F8Q5GHv
	 wk74+hznsgsIElvCjot5LS8yZxxHl2aL5eWtwSmscJx98z6+b4knK+9dKSwRC4JDs50pOPO88h1w
	 bhgzGqGzCAdEaxExq03cstlwXD+4nsePSjcN0W+9VK1LyPQC6LIzJW/5gf+ZwgaYuY0aIPdTNNA3
	 54MxghBsg5WC7taSbvn8sP9Q3KGBPXHx3XCJQYvoXgsnDA7BJb/Q8p23j3X4aJAs5whYxYGsE4MV
	 3dwqq7t2J746yus6FrspVLNpCbrF4bTKFvltXihSD8oduWygTXpakRft4reOg=
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: NanamiKite <nanami@yosoro.hk>
To: Conor Dooley <conor@kernel.org>
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 Nuno =?utf-8?q?S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Siratul Islam <siratul.islam@linux.dev>,
 Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: iio: imu: Add QST QMI8658C
Date: Mon, 21 Dec 2026 12:46:44 +0800
X-OQ-MSGID: <179782840468.51355.6206478365678558824@yosoro.hk>
In-Reply-To: <20261218-balcony-preachy-ce9fa28677f5@spud>
References: <20261218-qmi8658-v2-v3-0-9fa5c570c5ac@yosoro.hk>
 <20261218-qmi8658-v2-v3-1-9fa5c570c5ac@yosoro.hk>
 <20261218-balcony-preachy-ce9fa28677f5@spud>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Conor,

On Fri, 18 Dec 2026 18:29:23 +0000, Conor Dooley wrote:
> > Signed-off-by: NanamiKite <nanami@yosoro.hk>
>
> Is this your name?
> The patch seems fine otherwise..

Yes, that's the name I go by for my kernel contributions.

Thanks,
NanamiKite

