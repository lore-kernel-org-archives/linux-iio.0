Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.75.44.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922404;
	b=IXA8cM2JohhuoDmn3lbzRUY6PFzhlk3zYzNMB+gYoywdHl2hAgz7SvlSIPZO0hukQufj
	 uJRe58Hb2+rpqnIdfdoiTs+xRlUEkxniYaDqjGpnbeXRhTiEpBAh6oYW0gdbA6cQsC7Ow
	 VQMpxUfaUufvpYZSHazMOXFELtwlxzXkY5vno/AQw93fMEm8iY9/VYTVDF4m/ALNuR+fh
	 XogZdCjZvLYt4PFy2C/ZOyjM2dIn7g9HRTyZdat8J33Ke6jM3erjrKmhd9SN4yPw4mbL2
	 lC49Y4PMTP3eOQsWZJcw5nvBwQvJrCyhSzIBiTcCeQ/RY4UYik+bg1fRNJDH/NeGunw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922404;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=tdS0ndDQY70kCTJID+DdWDWuyb26LtSe9MoUue6ejuo=;
	b=WtagcMGLnlUs5HgYL0Me2j1wTFZUyYaHsuXLj3ebYHcH3iKDTCzB3nKpV27xPBqEYwxH
	 WSkd/nq1KFEGJ0ejncUpKjABGVJOf/RLxAuoyq/annon5hJAeW3DFV7WShf3eQuDSMPzE
	 EgAC+PxWJouSC7eBnM6p1eZIzVkoHtWb9aZzjwq5vUvw6nIxiYJja7da+23S2wHzwtsl3
	 OSzJUv9/CptzrET0MHMI9hIbBc31vk0SrXiuChEjwXSIWvSH30T86NEkimIwk3R8Abbkz
	 Lk0NSZ/FlzX/CA/zfNXKaTdyGR5756r4Cwy+k4TmR0z6cPPxmNCou84bc+qY/5VlEtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b="Kq/oIYjj";
	arc=none smtp.remote-ip=13.75.44.102
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 35BD8606A31A;
	Tue, 22 Dec 2026 06:53:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35BD8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Kq/oIYjj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=tdS0ndDQY70kCTJID+DdW
	DWuyb26LtSe9MoUue6ejuo=; b=Kq/oIYjjsh0IGs7cBs+jG1C3S097kwJFC9xCZ
	8mT1Qky80Zw356BYem7YyS+SEKAXaLkYJJkjYzN+TpOymcCm4nATy4GWTKUCzqfW
	dtmVpt+DJPvWaQ0xyGwiORDtE3W0qySMKh2W/ii5wDYMmHCfR52B3ztZud90hjL+
	AhkR3o=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgAn1h1iHipr1yPAAA--.38421S2;
	Tue, 22 Dec 2026 14:53:22 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wBHTV0PHiprhIwdAQ--.15699S11;
	Tue, 22 Dec 2026 14:53:20 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Vidhu Sarwal <vidhu.linux@gmail.com>
Cc: Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 Nuno =?utf-8?q?S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: imu: inv_mpu6050: release st->lock before
 disable_irq() in suspend
Date: Tue, 22 Dec 2026 14:51:56 +0800
Message-ID: <179792231622.288180.14229912704036290561@whu.edu.cn>
In-Reply-To:
 <CAFqz8L+jygW2JoGseoxV-8rA2qVoOWzJigQiSDcoN4Ym=YyvSw@mail.gmail.com>
References: <179791455483.243262.276498704293728521@whu.edu.cn>
 <CAFqz8L+jygW2JoGseoxV-8rA2qVoOWzJigQiSDcoN4Ym=YyvSw@mail.gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bg4BCgAn1h1iHipr1yPAAA--.38421S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUO87k0a2IF6ryUM7kC6x804xWl1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxSw2
	x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxVW8
	Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v26r
	xl6s0DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2xSY4AK6svPMxAIw28IcxkI7VAK
	I48JMxAIw28IcVCjz48v1sIEY20_GF4l4c8EcI0En4kS14v26r126r1DMxAqzxv26xkF7I
	0En4kS14v26r126r1DMxC20s026xCaFVCjc4AY6r1j6r4UMxCIbckI1I0E14v26r1Y6r17
	MI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67
	AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26F1j6w1UMIIF0xvE2Ix0
	cI8IcVCY1x0267AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4
	A2jsIE14v26r4UJVWxJr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVj
	vjDU0xZFpf9x0pRKLv_UUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgUJCGspRzUf2wAAsy

Hi Vidhu,

Thank you for confirming and for pointing to the already-applied patch
in iio.git fixes-togreg.  I will drop this duplicate patch.

Best regards,
Keqin Zhang

