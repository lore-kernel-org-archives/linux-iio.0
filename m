Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837724;
	b=EYuIwwYWXLZv4hmu6v7uKXCe/TXayEyEPsxNH6YwgAhbZeUzOwFqc3Cg0cgPo23zLCWX
	 NIwoi2r38CqQERCIUUOC35uiPxJBIUVLkpA3NfDB+kqdvlXIaF8JY+ZIoI28Aeuf/wQ/1
	 x72OIzI+InVuFSZ8rRztc4+fzfn5lNt891j7lUY2p/QQ3uXn7HafjeS6CrBpOXNzOTI02
	 NWuMhF6Wpe2ypp0deHmyX8duLqSlgU3kxeon+4JEchU7G4IsqWOg43vMbHdXeXBPKKhw9
	 JvF3Tvb1kfMBh+QeOPyqerWP8fxRDrEHN+SEJY8TbZoV48jtLr8/F4Yvp+WOLDZXNPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837724;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=0T/zVXjFj1a2uatHqEqamEYUs8GbKGND/twQwzG853k=;
	b=BD6Wpf66El5nJPTkkT+F1RFSC7xAWH8QArObFrUCWtO8Yrqw/ZT5+5zXuq4517TQMbN1
	 cRF5+W1TcsrW5bE/tMJyFDL35fwuLm+TOsARnWggJeQH2JIuNdkest3mOoTs3qsDCmsG7
	 OfsJ9CAzThfMLJdyQ2THsHeBvEQhKyVAIgvwAgeUitz1tvfrkcZNyuU6AQR9IMCaV4Y0S
	 b06xw2tjdwheYMORrG2JnRiOlItit0DkrTjZc1VyqhkL1vBen3cdJdjWclcoeKy/Itk/m
	 3ts33YuxFTjK4546foj1VOoR5VBkb0oivHoykOyJ9sFmtCYzztADgklKTgQH0rFIGXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87088606A339
	for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 07:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87088606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-03 (Coremail) with SMTP id rQCowABHmGOD0yhreYOPAA--.14010S8;
	Mon, 21 Dec 2026 15:21:54 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Michael Hennerich <michael.hennerich@analog.com>,
 Nuno =?utf-8?q?S=C3=A1?= <nuno.sa@analog.com>
Cc: linux-iio@vger.kernel.org
Subject:
 [BUG] iio: adc: ad4695: DMA buffers lack IIO_DMA_MINALIGN cacheline isolation
Date: Mon, 21 Dec 2026 07:21:39 -0000
Message-ID: <179783769963.7822.14347325670572644341@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:rQCowABHmGOD0yhreYOPAA--.14010S8
X-Coremail-Antispam: 1UD129KBjvJXoW7KFWrZryUAF4fJF48Xw17Awb_yoW8AF47pa
	yYgFsFkF4UJw18J3429F18ZFWYq3Z3W34rK395J34vqFs0yryxu3WYkFy8Za17ur1IkF4q
	vr12yayxu3WDZFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPvb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E
	87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij2
	8IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_Jryl
	Yx0Ex4A2jsIE14v26F4j6r4UJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2
	xSY4AK67AK6r4xMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E
	5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUXV
	WUAwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1I6r4UMIIF0xvE2Ix0cI8IcVCY
	1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI
	0_Cr0_Gr1UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuY
	vjxUqtC7DUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Separate `regmap_bus_data` into independent `__aligned(IIO_DMA_MINALIGN)` `tx` and `rx` buffers and ensure `raw_data`, `cnv_cmd`, and `cnv_cmd2` are each isolated to `IIO_DMA_MINALIGN` boundaries from `buf` and adjacent struct state.

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `drivers/iio/adc/ad4695.c:168`

```c
	/* Raw conversion data received. */
	IIO_DECLARE_DMA_BUFFER_WITH_TS(u16, buf, AD4695_MAX_VIN_CHANNELS + 1);
	u16 raw_data;
	/* Commands to send for single conversion. */
	u16 cnv_cmd;
	u8 cnv_cmd2;
	/* Buffer for storing data from regmap bus reads/writes */
	u8 regmap_bus_data[4];
};

static const struct regmap_range ad4695_regmap_rd_ranges[] = {
	regmap_reg_range(AD4695_REG_SPI_CONFIG_A, AD4695_REG_SPI_CONFIG_B),
	regmap_reg_range(AD4695_REG_DEVICE_TYPE, AD4695_REG_DEVICE_TYPE),
```

Analysis:
SPI DMA buffer cacheline-sharing defect in `drivers/iio/adc/ad4695.c:168` (`struct ad4695_state`).

Verification:
LP64 struct offset verification (`gcc -O2`) on representative layouts confirms DMA buffers share the same 64-byte cacheline with each other and adjacent driver state (`tle62x0_state`: `nr_gpio=40, tx_buff=48, rx_buff=52`; `snd_at73c213`: `wbuffer=64, rbuffer=66, lock=88`). Full kernel driver builds were not run.

Note: Verified struct layout still lacks cacheline/DMA alignment on `torvalds/linux` master. Because SPI DMA buffer isolation changes struct layout and requires Kbuild/driver-owner confirmation (no full kernel build or hardware test was run locally), this is reported as a bug report rather than an untested patch.

--
wangyang
wangyang25@otcaix.iscas.ac.cn

