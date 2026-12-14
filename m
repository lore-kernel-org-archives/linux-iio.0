Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797212455;
	b=s4/jqVUmwvQh1Fj17QcOArPCONmkXaKGEllvtEBAvVXhYvjDCZi/fmqJiqcrpfW9GKzj
	 oOu31Rqhu/JDvyLjMZSpczffr00muQvxSgxpltnuFnVmDZvxVlIVi2gElboZS8ssLp0n+
	 WoC4qTaayad2jc6j/i9OqVu6DIsQjvyHrqHVgks2X55+S3kP4z8Ffv2UicT1nGS50E8y9
	 6GyX0EIxVCnNnlf7AUQ8ekmgx3wMezvxoorr52SuLgDB0c8pNMDfvvGK7eUs2UIkU6Emi
	 A+ELzOlE/aduHoBVMrbQ2wCnr0ckfS+QlB8ox5iyedwEQ5JoVuRMIIwxzz0In6Ye/rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212455;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RsKdRnpaduubiOp71eHpd66lBXnKfeB+g+XL2MyZp3s=;
	b=KMRk2gRLoochqWjBVHvoGn6Ih3iQXzC8X63m8DbKos9oCJ5/NbmDmxcjM1UTX62eBQDL
	 nTUkid3JSW7wtbEP1C3GtIyPJzI2t7sd0ON85FDUUTRbJZK20ZrjltW54SYjr/bYQcmYU
	 8wRydJK0I11722i8kszmlWqkMQMmqScUmk443JJCPg5qSXT7UzM3lbrR2wJ6EzkAAo1E9
	 ONRVMSZrg1T77kqQqYEjCDWtPjo/a94Xi7sQOsg0l8WbVm0169YeWkwLx0VnXu+WwP9yZ
	 L0/otuFqwPSNa8+lwrgsgUmvLNB2XkBZmWszlN/dKl4vYm9y9GHCT2jwuXGRxR2K6WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fWYiiVo9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6371606A31D;
	Mon, 14 Dec 2026 01:40:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fWYiiVo9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 385161F00936;
	Mon, 14 Dec 2026 01:40:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797212455;
	bh=RsKdRnpaduubiOp71eHpd66lBXnKfeB+g+XL2MyZp3s=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=fWYiiVo9BP0ygvwTyLJHuSVqnMIRlZ89wWVrle/+LH/36YdQO4bL7Qox9k5VHKIgB
	 6PFRU93iBmmVtZPK8AcD5xbv0uyK/eeYCqphH6ep2wiDmFo5e2ybJLFhkYqy3SC+23
	 60KRAX0n7jswlEYpLDpQtuwyECdqnqik9fPAcrUIhLrUAZ60NgemldHm2rwHk7suQ/
	 xCVp5XCGe0bitoIcN4ZBzkc/BYUeJBscDbbbu9P+h0dD51iWXH/f0X1VYEmVB2hqvY
	 A52WVqdLIv1xEZ3VC6xRBo8BhdgMfsrQw2Ir076nsK5Y/EQhB2R6CpRKuCk1Zuxj+I
	 ZfCM1E0/O6czg==
Date: Mon, 14 Dec 2026 01:40:48 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Venkat Yadlapati via B4 Relay
 <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Cc: venkat.yadlapati@yahoo.com, Jassi Brar <jassisinghbrar@gmail.com>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Jjian
 Zhou <Jjian.Zhou@mediatek.com>, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 linux-iio@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH 6/6] iio: common: Add the MediaTek SCP sensor hub
Message-ID: <20261214014048.07284f94@jic23-hlaptop>
In-Reply-To: <20261213-aries-scp-v1-6-c971ecd4f07f@yahoo.com>
References: <20261213-aries-scp-v1-0-c971ecd4f07f@yahoo.com>
	<20261213-aries-scp-v1-6-c971ecd4f07f@yahoo.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 13 Dec 2026 14:04:58 +0530
Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:

> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> On MediaTek phone SoCs such as the MT6983 (Dimensity 9000), the sensors
> are connected to the SCP, and its firmware reads them. The samples come
> through rings in memory shared with the AP, and the sensors are
> configured with IPI messages.
> 
> Add an IIO driver for the accelerometer, gyroscope, magnetometer, light,
> pressure, proximity and color sensors the firmware reports, with their
> mount matrices from the device tree.

Any datasheets, or vendor driver references would be good to add
as Datasheet / Link tags.

> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  MAINTAINERS                                        |    6 +
>  drivers/iio/common/Kconfig                         |    1 +
>  drivers/iio/common/Makefile                        |    1 +
>  drivers/iio/common/mtk_scp_sensorhub/Kconfig       |   15 +
>  drivers/iio/common/mtk_scp_sensorhub/Makefile      |    1 +
>  .../common/mtk_scp_sensorhub/mtk_scp_sensorhub.c   | 1048 ++++++++++++++++++++
>  6 files changed, 1072 insertions(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 66693527f57c..250033b07168 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17462,6 +17462,12 @@ M:	Sean Wang <sean.wang@mediatek.com>
>  S:	Maintained
>  F:	drivers/char/hw_random/mtk-rng.c
>  
> +MEDIATEK SCP SENSOR HUB DRIVER
> +M:	Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> +L:	linux-iio@vger.kernel.org

Drop the list entry. We've recently decided that the top level
IIO one is good enough to fill in the list.  There is a patch on list
removing all existing L entries. I'll pick it up soon.


> +S:	Maintained
> +F:	drivers/iio/common/mtk_scp_sensorhub/

> diff --git a/drivers/iio/common/mtk_scp_sensorhub/Makefile b/drivers/iio/common/mtk_scp_sensorhub/Makefile
> new file mode 100644
> index 000000000000..be96667f6ebf
> --- /dev/null
> +++ b/drivers/iio/common/mtk_scp_sensorhub/Makefile
> @@ -0,0 +1 @@
> +obj-$(CONFIG_MTK_SCP_SENSORHUB) += mtk_scp_sensorhub.o
> diff --git a/drivers/iio/common/mtk_scp_sensorhub/mtk_scp_sensorhub.c b/drivers/iio/common/mtk_scp_sensorhub/mtk_scp_sensorhub.c
> new file mode 100644
> index 000000000000..c5814a6b1af5
> --- /dev/null
> +++ b/drivers/iio/common/mtk_scp_sensorhub/mtk_scp_sensorhub.c
> @@ -0,0 +1,1048 @@

> +
> +/* Android sensor types */
> +#define SHUB_TYPE_ACCEL		1
> +#define SHUB_TYPE_MAGN		2
> +#define SHUB_TYPE_GYRO		4
> +#define SHUB_TYPE_LIGHT		5
> +#define SHUB_TYPE_PRESSURE	6
> +#define SHUB_TYPE_PROXIMITY	8

Makes me wonder what is in the holes :)
I assume other sensor types not present on this particular
device.

> +#define SHUB_TYPE_FRONT_CCT	95
> +#define SHUB_TYPE_COUNT		(U8_MAX + 1)


> +/* Placement of the shared buffers inside the scp_share carve-out */
> +struct shub_layout {
> +	u32 ofs[SHUB_SHM_NUM];
> +	u32 size[SHUB_SHM_NUM];

Can we name the various shared buffers so it is clear what each one is for?

> +};
> +
> +static const struct shub_layout mt6983_layout = {
> +	.ofs  = { 0x44a700, 0x706700, 0x716700, 0x717700, 0x719700, 0x719800 },
> +	.size = { 0x100000, 0x10000,  0x1000,   0x2000,   0x100,    0x100 },
> +};
> +
> +static const u32 shub_item_size[SHUB_SHM_NUM] = {
> +	sizeof(struct shub_data), sizeof(struct shub_super_data),
> +	sizeof(struct shub_info), sizeof(struct shub_debug),
> +	sizeof(struct shub_cmd), sizeof(struct shub_cmd),
> +};
> +
> +struct shub;
> +
> +struct shub_sensor {
> +	struct shub *hub;
> +	struct iio_dev *indio;

See below. This wants to go away.

> +	u8 type;
> +	u32 gain;
> +	char name[17];
> +	char vendor[17];
> +	struct mutex lock;	/* enable state */
> +	bool buffer_on;
> +	bool raw_on;
> +	u32 period_us;
> +	s32 last[6];
> +	bool have_sample;
> +	struct completion sample;
> +	struct delayed_work idle_work;
> +	struct iio_mount_matrix mount;
> +};
> +
> +struct shub {
> +	const struct shub_layout *layout;
> +	struct device *dev;
> +	struct mtk_tinysys_scp *scp;
> +	void *shm;
> +	phys_addr_t shm_phys;
> +	resource_size_t shm_size;
> +	struct shub_ring ring[SHUB_SHM_NUM];
> +
> +	struct mutex comm_lock;	/* one control transaction at a time */
> +	u8 seq;

I suspect someone will suggest you run pahole on this.
It may not matter in practice, but nice to know if there are easy
ways to save on size.

> +	struct completion ack_done;
> +	struct shub_ack ack;
> +	struct completion ready_done;
> +	struct completion list_done;
> +	u32 list_wp;
> +
> +	struct notifier_block nb;
> +	struct work_struct boot_work;
> +	struct work_struct data_work;
> +	DECLARE_KFIFO(wp_fifo, struct shub_data_pos, 64);

Why that size?

> +	spinlock_t fifo_lock;	/* WP FIFO and data_ready */
> +	bool data_ready;
> +	bool booted;
> +
> +	struct shub_sensor *sensor[SHUB_TYPE_COUNT];
As below. I'd make this
	struct iio_dev *sensor[];

> +};
> +
> +static u8 shub_crc8(const u8 *p, unsigned int len)
> +{
> +	static const u8 tbl[32] = {
> +		0x00, 0x5e, 0xbc, 0xe2, 0x61, 0x3f, 0xdd, 0x83,
> +		0xc2, 0x9c, 0x7e, 0x20, 0xa3, 0xfd, 0x1f, 0x41,
> +		0x00, 0x9d, 0x23, 0xbe, 0x46, 0xdb, 0x65, 0xf8,
> +		0x8c, 0x11, 0xaf, 0x32, 0xca, 0x57, 0xe9, 0x74,
> +	};
> +	u8 crc = 0;
> +
> +	while (len--) {
> +		crc ^= *p++;
> +		crc = tbl[crc & 0xf] ^ tbl[16 + (crc >> 4)];
> +	}
> +	return crc;

I got lazy and asked an LLM which crc table this is...
Answer (which may be correct :) is:

DECLARE_CRC8_TABLE(shub_crc8_table);

/* once, e.g. in probe() or module init */
crc8_populate_lsb(shub_crc8_table, 0x8c);

/* call sites */
crc = crc8(shub_crc8_table, buf, len, 0);

It is pretty unusual to need to spin your own crc in the
kernel!

> +}
> +
> +static int shub_notify(struct shub *hub, u8 type, u8 cmd, s32 value,
> +		       u8 length)
> +{
> +	struct shub_notify n = {
> +		.sensor_type = type,
> +		.command = cmd,
> +		.length = length,
> +		.value[0] = value,
> +	};
> +	int ret;
> +
> +	mutex_lock(&hub->comm_lock);
guard() 
> +	n.sequence = hub->seq;
> +	n.crc8 = shub_crc8((u8 *)&n, 4);
I'd be tempted to initialize whole thing here
	n = (struct shub_notify) {
	};

Slightly more work under the lock, but cleaner code and I doubt the
perf difference matters.

> +	ret = mtk_tinysys_scp_ipi_send(hub->scp, MTK_SCP_IPI_OUT_SENSOR_NOTIFY,
> +				       &n, sizeof(n));

	if (ret)
		return ret;

	hub->sec++;

	return 0;

> +	if (!ret)
> +		hub->seq++;
> +	mutex_unlock(&hub->comm_lock);
> +	return ret;
> +}
> +
> +static int shub_ctrl(struct shub *hub, u8 type, u8 cmd, const void *data,
> +		     u8 length)
> +{
> +	struct shub_ctrl c = {
> +		.sensor_type = type,
> +		.command = cmd,
> +		.length = length,
> +	};
> +	int ret, retry;
> +
> +	if (length > sizeof(c.data))
> +		return -EINVAL;
> +	memcpy(c.data, data, length);
> +
> +	mutex_lock(&hub->comm_lock);

guard();

> +	for (retry = 0; retry < 3; retry++) {

Why the retries?  Why this number?

> +		c.sequence = hub->seq++;
> +		c.crc8 = shub_crc8((u8 *)&c, 4);
> +		reinit_completion(&hub->ack_done);
> +		ret = mtk_tinysys_scp_ipi_send(hub->scp,
> +					       MTK_SCP_IPI_OUT_SENSOR_CTRL,
> +					       &c, 8 + length);

Where did magic 8 come from?

> +		if (ret)
> +			continue;
> +		if (!wait_for_completion_timeout(&hub->ack_done,
> +						 msecs_to_jiffies(200))) {
> +			ret = -ETIMEDOUT;
> +			continue;
> +		}
> +		if (hub->ack.sequence != c.sequence ||
> +		    hub->ack.sensor_type != type || hub->ack.command != cmd) {
> +			ret = -EPROTO;
> +			continue;
> +		}
> +		ret = hub->ack.ret_val < 0 ? -EREMOTEIO : 0;
> +		break;
> +	}
> +	mutex_unlock(&hub->comm_lock);
> +
> +	if (ret)
> +		dev_err(hub->dev, "ctrl type %u cmd %u failed: %d\n",
> +			type, cmd, ret);
> +	return ret;
> +}
> +
> +static void shub_ring_init(struct shub *hub, struct shub_ring *r, u32 ofs,
> +			   u32 size, u32 item_size)
> +{
> +	r->base = hub->shm + ofs;
> +	r->phys = hub->shm_phys + ofs;
> +	r->size = size;
> +	r->item_size = item_size;
> +	r->wp = 0;
	*r = (struct shub_ring) {
		.base = ...

	};
Avoids need to think about whether anything was left unintialized.

> +	WRITE_ONCE(r->base->wp, 0);
> +	WRITE_ONCE(r->base->rp, 0);
> +	WRITE_ONCE(r->base->item_size, item_size);
> +	WRITE_ONCE(r->base->buffer_size,
> +		   (size - sizeof(*r->base)) / item_size * item_size);
> +	/* Publish the empty ring before the SCP is told where it is */
> +	wmb();
> +}
> +
> +static bool shub_rings_configured(struct shub *hub)
> +{
> +	const struct shub_layout *layout = hub->layout;
> +	unsigned int i;
> +
> +	for (i = 0; i < SHUB_SHM_NUM; i++) {

	for (unsigned...

> +		struct shub_shm_base *base = hub->shm + layout->ofs[i];
> +		u32 item_size = shub_item_size[i];
> +		u32 capacity = rounddown(layout->size[i] - sizeof(*base), item_size);
> +
> +		if (READ_ONCE(base->item_size) != item_size ||
> +		    READ_ONCE(base->buffer_size) != capacity)
> +			return false;
> +	}
> +	return true;
> +}

> +
> +static void shub_report(struct shub *hub, const struct shub_data *d)
> +{
> +	struct shub_sensor *s;
> +	struct {
> +		s32 v[ARRAY_SIZE(d->value)];
> +		aligned_s64 ts;
> +	} scan = {};
> +	int n;
> +
> +	if (d->action != SHUB_ACTION_DATA)
> +		return;
> +	s = hub->sensor[d->sensor_type];

As below, this can be the iio_dev and then we get to s via
s = iio_priv() on that.

> +	if (!s)
> +		return;
> +
> +	memcpy(s->last, d->value, sizeof(s->last));
> +	WRITE_ONCE(s->have_sample, true);
> +	complete_all(&s->sample);
> +
> +	if (READ_ONCE(s->buffer_on)) {

I haven't look closely, but bit surprised you can't use
iio_buffer_enabled(); rather than a local tracking of that.

> +		n = s->indio->num_channels - 1;
> +		memcpy(scan.v, d->value, n * sizeof(s32));
> +		iio_push_to_buffers_with_ts(s->indio, &scan, sizeof(scan),
> +					    iio_get_time_ns(s->indio));
> +	}
> +}


> +
> +static int shub_read_sample(struct shub_sensor *s, int index, int *val)
> +{
> +	int ret = 0;
> +
> +	mutex_lock(&s->lock);

scope_guard() is perhaps useful her.

> +	if (!s->raw_on && !s->buffer_on) {
> +		WRITE_ONCE(s->have_sample, false);
> +		ret = shub_sensor_set(s, true);
> +		if (ret)
> +			goto out;
> +		s->raw_on = true;
> +	}
> +	s->raw_on = true;
> +	mod_delayed_work(system_dfl_wq, &s->idle_work, msecs_to_jiffies(5000));
> +	mutex_unlock(&s->lock);
> +
> +	if (!READ_ONCE(s->have_sample) &&
> +	    !wait_for_completion_timeout(&s->sample, msecs_to_jiffies(1500)))
> +		return -ETIMEDOUT;
> +	*val = s->last[index];
> +	return IIO_VAL_INT;
> +out:
> +	mutex_unlock(&s->lock);
> +	return ret;
> +}

> +
> +static int shub_write_raw(struct iio_dev *indio, struct iio_chan_spec const *ch,
> +			  int val, int val2, long mask)
> +{
> +	struct shub_sensor *s = iio_priv(indio);
> +	int ret = 0;
> +
> +	if (mask != IIO_CHAN_INFO_SAMP_FREQ || val <= 0 || val > 500)
> +		return -EINVAL;
> +
> +	mutex_lock(&s->lock);
> +	s->period_us = USEC_PER_SEC / val;
> +	if (s->raw_on || s->buffer_on)
> +		ret = shub_sensor_set(s, true);
> +	mutex_unlock(&s->lock);

Similar to cases below. Use guard and look for simplifications that
become possible.

> +	return ret;
> +}
> +
> +static const struct iio_info shub_iio_info = {
> +	.read_raw = shub_read_raw,
> +	.write_raw = shub_write_raw,
> +};
> +
> +static int shub_buffer_postenable(struct iio_dev *indio)
> +{
> +	struct shub_sensor *s = iio_priv(indio);
> +	int ret = 0;
> +
> +	mutex_lock(&s->lock);
> +	if (!s->raw_on)
> +		ret = shub_sensor_set(s, true);
> +	if (!ret)

Handler errors out of line, not good values.

> +		WRITE_ONCE(s->buffer_on, true);
> +	mutex_unlock(&s->lock);
Similar to below. Can be simplified once you have guard in place.
> +	return ret;
> +}
> +
> +static int shub_buffer_predisable(struct iio_dev *indio)
> +{
> +	struct shub_sensor *s = iio_priv(indio);
> +	int ret = 0;
> +
> +	mutex_lock(&s->lock);

guard()

> +	WRITE_ONCE(s->buffer_on, false);
	if (s->raw_on);
		return 0;

	return shub_sensor_set();
> +	if (!s->raw_on)
> +		ret = shub_sensor_set(s, false);
> +	mutex_unlock(&s->lock);
> +	return ret;
> +}

> +/*
> + * Under-display light sensor: the firmware subtracts the panel's own light
> + * given the backlight level and the colour of the pixels above the sensor
> + * (vendor kernel: every 440 ms). Write "<brightness> <r> <g> <b>".

If the firmware is subtracting it, can the firmware not get it directly?
Feels very odd to route this via a custom userspace ABI.

> + */
> +struct shub_als_param {
> +	s16 brightness;
> +	u8 pad[2];
> +	s16 rgb[3];
> +	u8 pad2[2];
> +} __packed;
> +
> +static ssize_t shub_write_display(struct iio_dev *indio, uintptr_t priv,
> +				  const struct iio_chan_spec *chan,
> +				  const char *buf, size_t len)
> +{
> +	struct shub_sensor *s = iio_priv(indio);
> +	struct shub_als_param p = {};
> +	int b, r, g, bl, ret;
> +
> +	if (sscanf(buf, "%d %d %d %d", &bl, &r, &g, &b) != 4)
That doesn't seem like a very 'sysfs' style ABI. Which tends to
be on thing per channel.

Anyhow as asked below, need docs.

> +		return -EINVAL;
> +	p.brightness = bl;
> +	p.rgb[0] = r;
> +	p.rgb[1] = g;
> +	p.rgb[2] = b;
> +	ret = shub_ctrl(s->hub, s->type, SHUB_CTRL_SET_ALS_PARAM, &p,
> +			sizeof(p));
> +	return ret ?: len;
> +}
> +
> +static const struct iio_chan_spec_ext_info shub_light_ext_info[] = {
> +	{
> +		.name = "display",
This seems to be custom ABI.  Add an ABI doc so we can discuss whether
it makes sense or if something else fits better.

Documentation/ABI/testing/sysfs-bus-iio-mtk-scp if we have
to do something custom. Key thing is custom ABI is somewhat
useless to typical userspace so where possible we avoid it.

> +		.shared = IIO_SEPARATE,
> +		.write = shub_write_display,
> +	},
> +	{ }
> +};
> +
> +#define SHUB_CHAN(_type, _mod, _idx) {					\
> +	.type = _type,							\
> +	.modified = (_mod) != 0,					\
> +	.channel2 = _mod,						\
> +	.info_mask_separate = BIT(IIO_CHAN_INFO_RAW),			\
> +	.info_mask_shared_by_type = BIT(IIO_CHAN_INFO_SCALE),		\
> +	.info_mask_shared_by_all = BIT(IIO_CHAN_INFO_SAMP_FREQ),	\
> +	.scan_index = _idx,						\
> +	.ext_info = (_mod) ? shub_ext_info :				\
> +		    (_type) == IIO_LIGHT ? shub_light_ext_info : NULL,	\
> +	.scan_type = {							\
> +		.sign = 's',						\
> +		.realbits = 32,						\
> +		.storagebits = 32,					\
> +		.endianness = IIO_CPU,					\
> +	},								\
> +}
> +
> +#define SHUB_XYZ(_type) {						\
> +	SHUB_CHAN(_type, IIO_MOD_X, 0),					\
> +	SHUB_CHAN(_type, IIO_MOD_Y, 1),					\
> +	SHUB_CHAN(_type, IIO_MOD_Z, 2),					\
> +	IIO_CHAN_SOFT_TIMESTAMP(3),					\
> +}
> +
> +static const struct iio_chan_spec shub_accel_chans[] = SHUB_XYZ(IIO_ACCEL);
> +static const struct iio_chan_spec shub_gyro_chans[] = SHUB_XYZ(IIO_ANGL_VEL);
> +static const struct iio_chan_spec shub_magn_chans[] = SHUB_XYZ(IIO_MAGN);
> +static const struct iio_chan_spec shub_light_chans[] = {
> +	SHUB_CHAN(IIO_LIGHT, 0, 0), IIO_CHAN_SOFT_TIMESTAMP(1),
> +};
> +
> +static const struct iio_chan_spec shub_pressure_chans[] = {
> +	SHUB_CHAN(IIO_PRESSURE, 0, 0), IIO_CHAN_SOFT_TIMESTAMP(1),

Put these on separate lines, just so all the different sensors
follow similar style.

> +};
> +
> +static const struct iio_chan_spec shub_prox_chans[] = {
> +	SHUB_CHAN(IIO_PROXIMITY, 0, 0), IIO_CHAN_SOFT_TIMESTAMP(1),
> +};
> +
> +/* The TCS3408 color data contains red, green, blue, clear and wideband counts. */
> +static const struct iio_chan_spec shub_color_chans[] = {
> +	SHUB_CHAN(IIO_INTENSITY, IIO_MOD_LIGHT_RED, 0),
> +	SHUB_CHAN(IIO_INTENSITY, IIO_MOD_LIGHT_GREEN, 1),
> +	SHUB_CHAN(IIO_INTENSITY, IIO_MOD_LIGHT_BLUE, 2),
> +	SHUB_CHAN(IIO_INTENSITY, IIO_MOD_LIGHT_CLEAR, 3),
> +	SHUB_CHAN(IIO_INTENSITY, IIO_MOD_LIGHT_BOTH, 4),
> +	IIO_CHAN_SOFT_TIMESTAMP(5),
> +};

> +static int shub_add_sensor(struct shub *hub, const struct shub_info *info)
> +{
> +	struct iio_dev *indio;
> +	struct shub_sensor *s;
> +	unsigned int i;
> +	int ret;
> +
> +	for (i = 0; i < ARRAY_SIZE(shub_types); i++)
> +		if (shub_types[i].type == info->sensor_type)
> +			break;
> +	if (i == ARRAY_SIZE(shub_types) || hub->sensor[info->sensor_type])

The second condition seems unrelated to the loop. Lift it before it?

> +		return 0;
> +
> +	indio = devm_iio_device_alloc(hub->dev, sizeof(*s));
> +	if (!indio)
> +		return -ENOMEM;
> +
> +	s = iio_priv(indio);
> +	s->hub = hub;
> +	s->indio = indio;
That's normally an alarm bell. Generally we keep all references flowing
from the iio_dev to the iio_priv() space and not the reverse.

I think it just means making hub->sensors[] an array of the struct
iio_dev objects rather than pointers deep inside them.


> +	s->type = info->sensor_type;
> +	s->gain = info->gain ?: 1;
> +	s->period_us = shub_types[i].period_us;
> +	strscpy(s->name, info->name, sizeof(s->name));
> +	strscpy(s->vendor, info->vendor, sizeof(s->vendor));
> +	mutex_init(&s->lock);
> +	init_completion(&s->sample);
> +	INIT_DELAYED_WORK(&s->idle_work, shub_idle_work);
> +
> +	/*
> +	 * "<suffix>-mount-matrix" on the sensor hub node; the firmware reports
> +	 * in the Android frame, which needs a rotation for Linux userspace.
> +	 */
> +	{
> +		char prop[32];
> +
> +		snprintf(prop, sizeof(prop), "%s-mount-matrix",
> +			 shub_types[i].suffix);
> +		ret = device_property_read_string_array(hub->dev, prop,
> +							s->mount.rotation,
> +							ARRAY_SIZE(s->mount.rotation));
> +		if (ret != ARRAY_SIZE(s->mount.rotation)) {
> +			static const char * const id[] = {
> +				"1", "0", "0", "0", "1", "0", "0", "0", "1" };
> +
> +			memcpy(s->mount.rotation, id, sizeof(id));
> +		}
> +	}
> +
> +	indio->name = devm_kasprintf(hub->dev, GFP_KERNEL, "scp-%s",
> +				     shub_types[i].suffix);
> +	indio->label = devm_kasprintf(hub->dev, GFP_KERNEL, "%s %s",
> +				      s->vendor, s->name);

Both those could fail, so need checking.

> +	indio->info = &shub_iio_info;
> +	indio->channels = shub_types[i].chans;
> +	indio->num_channels = shub_types[i].num;
> +	indio->modes = INDIO_DIRECT_MODE;
> +	indio->available_scan_masks = shub_scan_masks[indio->num_channels - 1];
> +
> +	ret = devm_iio_kfifo_buffer_setup(hub->dev, indio, &shub_buffer_ops);
> +	if (ret)
> +		return ret;
> +
> +	ret = devm_iio_device_register(hub->dev, indio);
> +	if (ret)
> +		return ret;
> +
> +	hub->sensor[s->type] = s;
> +	return 0;
> +}
> +
> +static int shub_get_list(struct shub *hub)
> +{
> +	struct shub_info info;
> +	int ret, n = 0;

> +
> +	WRITE_ONCE(hub->ring[SHUB_SHM_LIST].base->rp, 0);
> +	reinit_completion(&hub->list_done);
> +	ret = shub_notify(hub, 0, SHUB_NOTIFY_LIST, 0, 0);
> +	if (ret)
> +		return ret;
> +	if (!wait_for_completion_timeout(&hub->list_done,
> +					 msecs_to_jiffies(500)))
> +		return -ETIMEDOUT;
> +
> +	hub->ring[SHUB_SHM_LIST].wp = hub->list_wp;

Initialize n here. Makes it more obvious what it is for than doing it at the top.


> +	while (shub_ring_read(&hub->ring[SHUB_SHM_LIST], &info, sizeof(info)) == sizeof(info)) {
> +		if (!info.sensor_type || !info.gain)
> +			continue;
> +		info.name[15] = 0;
> +		info.vendor[15] = 0;
> +		dev_dbg(hub->dev, "sensor type %u: %s %s gain %u\n",
> +			info.sensor_type, info.vendor, info.name, info.gain);
> +		ret = shub_add_sensor(hub, &info);
> +		if (ret)
> +			dev_err(hub->dev, "type %u: %d\n", info.sensor_type, ret);

Carry on anyway?  Add a comment on why.

> +		n++;
> +	}
> +	return n;
> +}

> +static void shub_boot_work(struct work_struct *work)
> +{
> +	struct shub *hub = container_of(work, struct shub, boot_work);
> +	const struct shub_layout *l = hub->layout;
> +	unsigned long flags;
> +	unsigned int i;
> +	int ret, try;
> +
> +	/* The SCP can still send data notifications while the AP rebinds. */
> +	spin_lock_irqsave(&hub->fifo_lock, flags);
> +	hub->data_ready = false;
> +	kfifo_reset(&hub->wp_fifo);
> +	spin_unlock_irqrestore(&hub->fifo_lock, flags);
> +	cancel_work_sync(&hub->data_work);
> +
> +	for (try = 0; try < 10; try++) {

Add a comment on why this many retries, even if that is just say that
tests show this works.

	for (unsigned int try = 0;...

> +		reinit_completion(&hub->ready_done);
> +		ret = shub_notify(hub, 0, SHUB_NOTIFY_READY, 0, 0);
> +		if (!ret && wait_for_completion_timeout(&hub->ready_done,
> +							msecs_to_jiffies(500)))
> +			break;
> +		ret = ret ?: -ETIMEDOUT;
> +	}
> +	if (ret && !(ret == -ETIMEDOUT && shub_rings_configured(hub))) {
> +		dev_err(hub->dev, "no ready reply from sensor hub: %d\n", ret);
> +		return;
> +	}
> +	if (ret)
> +		dev_dbg(hub->dev, "reconnecting to the running sensor hub\n");
> +
> +	for (i = 0; i < SHUB_SHM_NUM; i++)

	as above.

> +		shub_ring_init(hub, &hub->ring[i], l->ofs[i], l->size[i],
> +			       shub_item_size[i]);
> +
> +	ret = shub_send_shm_config(hub);
> +	if (ret)
> +		return;
> +
> +	if (!hub->booted) {
> +		ret = shub_get_list(hub);
> +		if (ret < 0) {
> +			dev_err(hub->dev, "sensor list: %d\n", ret);
> +			return;
> +		}
> +		dev_dbg(hub->dev, "%d sensors\n", ret);
> +		hub->booted = true;
> +	}
> +
> +	spin_lock_irqsave(&hub->fifo_lock, flags);
> +	hub->data_ready = true;
> +	spin_unlock_irqrestore(&hub->fifo_lock, flags);
> +}

> +
> +static int shub_probe(struct platform_device *pdev)
> +{
> +	struct device *dev = &pdev->dev;
> +	const struct shub_layout *l = device_get_match_data(dev);
> +	struct resource res;
> +	struct shub *hub;
> +	int ret;
> +
> +	hub = devm_kzalloc(dev, sizeof(*hub), GFP_KERNEL);

devm_kzalloc_obj();

> +	if (!hub)
> +		return -ENOMEM;
> +	hub->dev = dev;
> +	hub->layout = l;
> +
> +	hub->scp = mtk_tinysys_scp_get(dev);
> +	if (IS_ERR(hub->scp))
> +		return dev_err_probe(dev, PTR_ERR(hub->scp), "no SCP\n");
> +
> +	ret = of_reserved_mem_region_to_resource(dev->of_node, 0, &res);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "no memory-region\n");
> +	hub->shm_phys = res.start;
> +	hub->shm_size = resource_size(&res);
> +	if (hub->shm_size < l->ofs[SHUB_SHM_NUM - 1] + l->size[SHUB_SHM_NUM - 1])
> +		return dev_err_probe(dev, -EINVAL, "memory-region too small\n");

Use a little more white space to help readability. I'd put a blank line here.

> +	hub->shm = devm_memremap(dev, res.start, hub->shm_size, MEMREMAP_WC);
> +	if (IS_ERR(hub->shm))
> +		return PTR_ERR(hub->shm);
> +
> +	mutex_init(&hub->comm_lock);
	ret = devm_mutex_init(dev, &hub->comm_lock);

If the lifetime matches. I haven't figured that out yet.

> +	init_completion(&hub->ack_done);
> +	init_completion(&hub->ready_done);
> +	init_completion(&hub->list_done);
> +	spin_lock_init(&hub->fifo_lock);
> +	INIT_KFIFO(hub->wp_fifo);
> +	INIT_WORK(&hub->boot_work, shub_boot_work);
> +	INIT_WORK(&hub->data_work, shub_data_work);
> +	platform_set_drvdata(pdev, hub);
> +
> +	ret = mtk_tinysys_scp_ipi_register(hub->scp, MTK_SCP_IPI_IN_SENSOR_CTRL,
> +					   shub_handle_ack, hub);
> +	if (ret)
> +		return ret;
> +	ret = mtk_tinysys_scp_ipi_register(hub->scp,
> +					   MTK_SCP_IPI_IN_SENSOR_NOTIFY,
> +					   shub_handle_notify, hub);
> +	if (ret)
> +		goto unregister_ctrl;
> +
> +	hub->nb.notifier_call = shub_scp_event;
> +	ret = mtk_tinysys_scp_register_notifier(hub->scp, &hub->nb);
> +	if (!ret)
> +		return 0;

Keep the error path as the out of line one.

	if (ret)
		goto unregister...
	
	return 0;

unregister_...

> +
> +	mtk_tinysys_scp_ipi_unregister(hub->scp, MTK_SCP_IPI_IN_SENSOR_NOTIFY);
> +unregister_ctrl:
> +	mtk_tinysys_scp_ipi_unregister(hub->scp, MTK_SCP_IPI_IN_SENSOR_CTRL);
> +	cancel_work_sync(&hub->data_work);
> +	return ret;
> +}
> +
> +static void shub_remove(struct platform_device *pdev)
> +{
> +	struct shub *hub = platform_get_drvdata(pdev);
> +	unsigned int i;
> +
> +	mtk_tinysys_scp_unregister_notifier(hub->scp, &hub->nb);
> +	mtk_tinysys_scp_ipi_unregister(hub->scp, MTK_SCP_IPI_IN_SENSOR_NOTIFY);
> +	mtk_tinysys_scp_ipi_unregister(hub->scp, MTK_SCP_IPI_IN_SENSOR_CTRL);
> +	cancel_work_sync(&hub->boot_work);
> +	cancel_work_sync(&hub->data_work);
> +	for (i = 0; i < SHUB_TYPE_COUNT; i++)
> +		if (hub->sensor[i])
> +			cancel_delayed_work_sync(&hub->sensor[i]->idle_work);
	for (unsigned int i = 0;

	
> +}
> +
> +static const struct of_device_id shub_of_match[] = {
> +	{ .compatible = "mediatek,mt6983-scp-sensorhub", .data = &mt6983_layout },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, shub_of_match);
> +
> +static struct platform_driver shub_driver = {
> +	.probe = shub_probe,
> +	.remove = shub_remove,
> +	.driver = {
> +		.name = "mtk-scp-sensorhub",
> +		.of_match_table = shub_of_match,
> +	},
> +};
> +module_platform_driver(shub_driver);
> +
> +MODULE_DESCRIPTION("MediaTek SCP sensor hub IIO driver");
> +MODULE_LICENSE("GPL");
> 

