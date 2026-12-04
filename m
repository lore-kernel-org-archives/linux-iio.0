Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796382862;
	b=iJe809Z89CEyHPbKBQNaWDD2pUQq/FdSBUxnKeBZTp2aEC8kMntTsIoWezXGjEAG9ztN
	 n1IdWKMoUTa5FIxhMMgdbx++zrtH0yz49jj1GflCf4pOMxJFziWbQYi/iVYxlHf19gJzE
	 fxzot2OD8UPL46nv/21uqaD1rm96X0KQHsK+GYV9+RfKmnJ3ekwtwEUG2du8VQVXF4Iac
	 S12wg4qnm66mpio7pZhZrpmHUlxazrZZaZsMHn5soKsx/ZnrYsaIrdYX74kEI4JYry0Nn
	 ox1i6IkYovh+uaNmEsGROMdWhyJv/DgQidPdROGnJvUGzCOYIsdkRuGYHJDocWSivOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382862;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tQyA898YW0XgG6pJoFk0CmC3g6IhNtGEkK+2EVgZ2ME=;
	b=OV2jMO1+eLocYMdkIk7W4Ml8y+sfY1dD/J1NPtf4Sc3jZR+Rf13Iz5DqA/vfexEo1MXx
	 gj6pv8kj83yAz4jVfYfUmwOBwNrM3fmJT5W0j4Md2ig+fn1u1LpEQS4uel618XYxgvUsf
	 9s8XH0EWUJydy6FEvUMJ/93kRAulkDwW6W9rz29R9/abZ34O8N+64l1Py+JyztqMHG/86
	 2K/OUR2VYwhPHc09tfOUhlcoYLuiLvZwrWQSjxeJV3bySUm06Tptfqlxbfko40tHsqgec
	 6xrs2OECGjSo/GXTbBelvyKqPccMIig51QTG7Pq9KRL7igHvfGrSPUa3O9OvfqLNrVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FXhFUwM6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E4D606A333
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 11:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FXhFUwM6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796382861;
	b=D/9R/94I1tM4k75Ue+0aWdVDsHXsF7svH7jhWfR6BU78wfm3kOvosWXqImTzRcIjhXux
	 0XA0HkH0PMpM7gZLv1hh5NpvboXxfMgvXwl/DCFyasBd9aYm0l6vAOeO4JGetPFsqyOoL
	 Q97UUE87FGTQ6y7HsSP6jJHEMEU2R0ZdSwimhX3KxkbeGA7AY80f1B73OGLj03BPHJ29D
	 1a7RQchfaABCCtWql+2FNTr5eYI0E8b9rBdn6O4ZrnH20609ZiPlJgCJA8E+U7iCApE9O
	 jPx5hlzTyxVRRxkNi3ZZTropOmtBcARLXh/MJUsImxei+/tjK5rNpIA3Y1slv/yJmQw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796382861;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tQyA898YW0XgG6pJoFk0CmC3g6IhNtGEkK+2EVgZ2ME=;
	b=Sep0oxXsaoPBgFVwBm78stIeu3N+mfKOXumwYTM4Mx5FKbFHqFAFDyjVp45BkpSwNBER
	 C4HOb1fdnF5goMr6JJrq8HTI0B0kJ0dqQ6Fgyo/F4tKbbuqhLLReBQJ/phhzmVwP8Rlty
	 CkWVK8fvBbR/dV7y0RsZepe2jWjHs9xJpV2efNBxrEeisw7UpJYjIRy54ULSZEl/XBsyb
	 numvMTFjTAp6uYE4ZY/kkgiHGhKzRaM9ETwnrsH/B7RLpa3axd9M9cnHJY6/jUtj5Ehb2
	 sCE3nFtFFrYsUn3sVtQO0wGHZLImnwltYWb5/k9EoBLB33jVHHWeWE9QN+A2UqytBBw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 82D241F00937;
	Fri,  4 Dec 2026 11:14:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796382861;
	bh=tQyA898YW0XgG6pJoFk0CmC3g6IhNtGEkK+2EVgZ2ME=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FXhFUwM6T/os4q++Dt557ipqzoodsnJakiCjbujS8pAIfqdur59SC+MOnbo52rz5B
	 tVFZbW3+f973jmseS6hL3c9kE3yyCLTxl9OX8dscAVErnsUOwhCUIbILXgFkdvYsA3
	 0utg59R5ATF4I+fkQ50izpMYGIGtQNzLY781vbzr5JHRq17evBuFAnjPCX6Zqe/Orr
	 s7lkDrPnpdmxE2xF0FuxKnVFADu5l0m3CyruHu67YjOCij7CkhXMTqRHPbfyDCa1QJ
	 5OBajmTy2h20ECgOtH/SvH8DGPb5gWD6BepNdGFY0JCkH/KBnDuIt3pk4oXU9R3QcE
	 Sg1zMS75G9giA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D9DEE4DA97;
	Fri,  4 Dec 2026 11:13:49 +0000 (UTC)
From: He Xin via B4 Relay <devnull+hexin.hexin.host@kernel.org>
Date: Fri, 04 Dec 2026 19:13:09 +0800
Subject: [PATCH v3 18/18] iio: accel: stk8312: support mount matrix
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-work-v3-18-c7b74b9bc63f@hexin.host>
References: <20261204-work-v3-0-c7b74b9bc63f@hexin.host>
In-Reply-To: <20261204-work-v3-0-c7b74b9bc63f@hexin.host>
To: linux-iio@vger.kernel.org, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Puranjay Mohan <puranjay@kernel.org>, 
 Marcelo Schmitt <marcelo.schmitt@analog.com>, 
 Antoniu Miclaus <antoniu.miclaus@analog.com>, 
 Ramona Gradinariu <ramona.gradinariu@analog.com>, 
 Petre Rodan <petre.rodan@subdimension.ro>
Cc: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, linux@analog.com, 
 He Xin <hexin@hexin.host>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796382823; l=2263;
 i=hexin@hexin.host; s=20261130; h=from:subject:message-id;
 bh=lh+DjJF4X5ke7PvGQJFsFBxV81nx8ei1NbqdFe9gJ3g=;
 b=Id3HH74GWOLy69m7Jy4hdWVz7YXwB6+HE6Tq/9SKUhTtym3XiOuF/IBb9PprF/Pe5F5dKsq5X
 9rwYww2Eg7KAv6/1i07C8RhT2dY3svkUykGLqiKvZHkOri1ha3ZzjHF
X-Developer-Key: i=hexin@hexin.host; a=ed25519;
 pk=XShmjlZrsbSLtSY1GT4Ptl+4KQ/QVjE9VGdvbN87rFk=
X-Endpoint-Received: by B4 Relay for hexin@hexin.host/20261130 with
 auth_id=1691
X-Original-From: He Xin <hexin@hexin.host>
Reply-To: hexin@hexin.host
Content-Transfer-Encoding: 7bit

From: He Xin <hexin@hexin.host>

The driver ignores the mount matrix described by the firmware (ACPI
_DSD "mount-matrix" or the devicetree property), so the orientation
reported to userspace is wrong whenever the sensor is not mounted
axis-aligned with the display.

Read the mount matrix at probe time and expose it through
IIO_MOUNT_MATRIX(), as several other accelerometer drivers already do.

Signed-off-by: He Xin <hexin@hexin.host>
---
 drivers/iio/accel/stk8312.c | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/drivers/iio/accel/stk8312.c b/drivers/iio/accel/stk8312.c
index 50840c3440..f44198b53b 100644
--- a/drivers/iio/accel/stk8312.c
+++ b/drivers/iio/accel/stk8312.c
@@ -78,8 +78,18 @@ static const struct {
 	{12, 500000}, {6, 250000}, {3, 125000}
 };
 
+static const struct iio_mount_matrix *
+stk8312_get_mount_matrix(const struct iio_dev *indio_dev,
+			 const struct iio_chan_spec *chan);
+
+static const struct iio_chan_spec_ext_info stk8312_ext_info[] = {
+	IIO_MOUNT_MATRIX(IIO_SHARED_BY_TYPE, stk8312_get_mount_matrix),
+	{ }
+};
+
 #define STK8312_ACCEL_CHANNEL(index, reg, axis) {			\
 	.type = IIO_ACCEL,						\
+	.ext_info = stk8312_ext_info,					\
 	.address = reg,							\
 	.modified = 1,							\
 	.channel2 = IIO_MOD_##axis,					\
@@ -115,8 +125,18 @@ struct stk8312_data {
 		s8 chans[3];
 		aligned_s64 timestamp;
 	} scan;
+	struct iio_mount_matrix orientation;
 };
 
+static const struct iio_mount_matrix *
+stk8312_get_mount_matrix(const struct iio_dev *indio_dev,
+			 const struct iio_chan_spec *chan)
+{
+	struct stk8312_data *data = iio_priv(indio_dev);
+
+	return &data->orientation;
+}
+
 static IIO_CONST_ATTR(in_accel_scale_available, STK8312_SCALE_AVAIL);
 
 static IIO_CONST_ATTR_SAMP_FREQ_AVAIL("3.125 6.25 12.5 25 50 100 200 400");
@@ -516,6 +536,13 @@ static int stk8312_probe(struct i2c_client *client)
 		return -ENOMEM;
 
 	data = iio_priv(indio_dev);
+
+	if (!iio_read_acpi_mount_matrix(&client->dev, &data->orientation, "ROTM")) {
+		ret = iio_read_mount_matrix(&client->dev, &data->orientation);
+		if (ret)
+			return ret;
+	}
+
 	data->client = client;
 	i2c_set_clientdata(client, indio_dev);
 	mutex_init(&data->lock);

-- 
2.53.0


