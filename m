Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798755751;
	b=os729/xEcEnLf4H80pB2gZpB48Deb237xo+zNH0R0nXRk3Z/Pe+aLANxhuiOl3XVFIjG
	 VsdOA8HHNgglBql8KY10+i1b86AITUOjMdEEwFLKfkTHl47GxopsFXinG6F1SQ0WAVs3V
	 EDf76Q/8I7V1VA14FDh/MqCqtVHfog2Ri2khUdadLIm9sOfYNQcYnRfDKKcLgDE7jJ2Al
	 HTQjs2wBgjojV2U6NC4J1rO8ewPjJDOeWOfMqQSxM1OYfq7T7GvXDvo3OHQdIt8WmPXtK
	 qPsICnUV/YDaZKFjA0jJF9uiygjHYZL82A+PkOt3HTCcasIUOkZJC+GweDDeyrlbIGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798755751;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QmgfpwoiE15yX1E9EM04F9kOaN7jBnXGFstm5AiDvAY=;
	b=sI7kydBVqHszN8xjifmhwSJpq2wZx3voj8XFxYzTgJWpC6+YJGYQeBFMI8IsBMELeeod
	 CkHf0zGvObEqoLaSg53vV4SIz1XCG+k9Sr6V1qOJBgXYZkhHWD6Kz5ass2vqPJnl84Bkv
	 WZJN4mNZUuDJqtKDzYYsJ7vdP/6dDF/8Tx+HWFGpqnV5TX81sXLiUlMl+CEbv8m7oXVDY
	 SXw38aqKx7QdMbRS6KrWRUAAjlIyezYD0Ola4w2ltwNsTBRsL1tIAoOP5FG9LaFxpIdgn
	 QHSo9UZhIYKnzOYKoKFXuN+oax28J2TL28iVVf2A88vGOGXf6D9BafkaFfBS09j2qAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sTrvwCZr;
	arc=none smtp.remote-ip=91.218.175.114
Received: from out-114.mta0.migadu.com (out-114.mta0.migadu.com [91.218.175.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A16E606A31F
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 22:22:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A16E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sTrvwCZr
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7+WJlmE0DTlD2vuQQojdLwIStfuCkoX9qDaA+8xSxdE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798755748; v=1; x=1799360548;
 b=sTrvwCZrFJYYWdmrQoRH9ycIaaHd20UqQ9sYRogi5H2wvnmBxzXaasX6jalArgQ/EdlKtIyG
 CR/peJfa1j9ssw5efUOEmGsF/VREHVKbWS5pFhK4GS6IvAn0SM3bvh2/k9vMVInXm1e9kky6Rva
 R3oBdRfbICQC/8ySfOSd3vm4=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4e1c279ffbf340fb;
	Thu, 31 Dec 2026 22:22:28 +0000
X-Mizu-Trace-ID: 4e1c279ffbf340fb
X-Migadu-Flow: FLOW_OUT
From: Siratul Islam <siratul.islam@linux.dev>
Date: Fri, 01 Jan 2027 04:22:20 +0600
Subject: [PATCH RFC v2 1/4] iio: core: add mount matrix helpers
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
Content-Transfer-Encoding: 7bit
Message-Id: <20270101-rfc-iio-core-mount-matrix-v2-1-64ac5debb4b0@linux.dev>
References: <20270101-rfc-iio-core-mount-matrix-v2-0-64ac5debb4b0@linux.dev>
In-Reply-To: <20270101-rfc-iio-core-mount-matrix-v2-0-64ac5debb4b0@linux.dev>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, Siratul Islam <siratul.islam@linux.dev>, 
 hexin@hexin.host, Andy Shevchenko <andriy.shevchenko@intel.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798755743; l=10684;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=7+WJlmE0DTlD2vuQQojdLwIStfuCkoX9qDaA+8xSxdE=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QHktq/KG7F0D5KBlTrtlROpMf5K5wcQNC4lY42Yw0ZcQ9cyJAdupPR7Uku3cIq9bho9LUxfft7C
 JLP2BX7mdWwU=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

- Add helpers to core for mount matrix registration
  so that drivers don't have to reinvent the same process everytime.
- Add struct iio_mount_matrix_info* to iio_dev_opaque and allocate it for
  the drivers internally, only when needed. This struct contains the
  mount matrix and other information passed by the registration helpers.
- Generate sysfs attributes automatically based on
  iio_mount_matrix_info

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Suggested-by: Jonathan Cameron <jic23@kernel.org>
Signed-off-by: Siratul Islam <siratul.islam@linux.dev>
---
 drivers/iio/industrialio-core.c | 150 ++++++++++++++++++++++++++++++++++++++--
 include/linux/iio/iio-opaque.h  |   2 +
 include/linux/iio/iio.h         |   5 ++
 3 files changed, 153 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/industrialio-core.c b/drivers/iio/industrialio-core.c
index e96cb271755f..756741bc25bc 100644
--- a/drivers/iio/industrialio-core.c
+++ b/drivers/iio/industrialio-core.c
@@ -529,6 +529,13 @@ ssize_t iio_enum_write(struct iio_dev *indio_dev,
 }
 EXPORT_SYMBOL_GPL(iio_enum_write);
 
+struct iio_mount_matrix_info {
+	struct iio_mount_matrix matrix;
+	enum iio_shared_by shared_by;
+	enum iio_chan_type type;
+	bool output;
+};
+
 static const struct iio_mount_matrix iio_mount_idmatrix = {
 	.rotation = {
 		"1", "0", "0",
@@ -545,6 +552,14 @@ static int iio_setup_mount_idmatrix(const struct device *dev,
 	return 0;
 }
 
+static ssize_t iio_emit_mount_matrix(const struct iio_mount_matrix *mtx, char *buf)
+{
+	return sysfs_emit(buf, "%s, %s, %s; %s, %s, %s; %s, %s, %s\n",
+			  mtx->rotation[0], mtx->rotation[1], mtx->rotation[2],
+			  mtx->rotation[3], mtx->rotation[4], mtx->rotation[5],
+			  mtx->rotation[6], mtx->rotation[7], mtx->rotation[8]);
+}
+
 ssize_t iio_show_mount_matrix(struct iio_dev *indio_dev, uintptr_t priv,
 			      const struct iio_chan_spec *chan, char *buf)
 {
@@ -557,10 +572,7 @@ ssize_t iio_show_mount_matrix(struct iio_dev *indio_dev, uintptr_t priv,
 	if (!mtx)
 		mtx = &iio_mount_idmatrix;
 
-	return sysfs_emit(buf, "%s, %s, %s; %s, %s, %s; %s, %s, %s\n",
-			  mtx->rotation[0], mtx->rotation[1], mtx->rotation[2],
-			  mtx->rotation[3], mtx->rotation[4], mtx->rotation[5],
-			  mtx->rotation[6], mtx->rotation[7], mtx->rotation[8]);
+	return iio_emit_mount_matrix(mtx, buf);
 }
 EXPORT_SYMBOL_GPL(iio_show_mount_matrix);
 
@@ -597,6 +609,82 @@ int iio_read_mount_matrix(struct device *dev, struct iio_mount_matrix *matrix)
 }
 EXPORT_SYMBOL(iio_read_mount_matrix);
 
+/**
+ * iio_register_mount_matrix_from_fw_ext() - register firmware provided mount matrix
+ *
+ * @dev:		device the mounting matrix is read from
+ * @indio_dev:		IIO device to associate the mount matrix with
+ * @acpi_method:	(Optional) ACPI method name
+ * @shared_by:		IIO_SHARED_BY_ALL, IIO_SHARED_BY_DIR or IIO_SHARED_BY_TYPE
+ * @output:		output if true, input channels otherwise
+ * @type:		channel type for IIO_SHARED_BY_TYPE
+ *
+ * Use this when configurability provided by iio_register_mount_matrix_from_fw
+ * is not enough, or IIO_SHARED_BY_ALL is not desired.
+ *
+ * Returns: 0 if success, or a negative error code on failure.
+ */
+int iio_register_mount_matrix_from_fw_ext(struct device *dev, struct iio_dev *indio_dev,
+					  char *acpi_method, enum iio_shared_by shared_by,
+					  bool output, enum iio_chan_type type)
+{
+	struct iio_dev_opaque *dev_opaque = to_iio_dev_opaque(indio_dev);
+	struct iio_mount_matrix_info *matrix_info;
+	int ret;
+
+	if (dev_opaque->mount_matrix_info)
+		return -EEXIST;
+
+	if (shared_by != IIO_SHARED_BY_ALL && shared_by != IIO_SHARED_BY_DIR &&
+	    shared_by != IIO_SHARED_BY_TYPE)
+		return -EINVAL;
+
+	matrix_info = kzalloc_obj(*matrix_info);
+	if (!matrix_info)
+		return -ENOMEM;
+
+	if (!iio_read_acpi_mount_matrix(dev, &matrix_info->matrix, acpi_method)) {
+		ret = iio_read_mount_matrix(dev, &matrix_info->matrix);
+		if (ret) {
+			kfree(matrix_info);
+			return ret;
+		}
+	}
+
+	matrix_info->output = output;
+	matrix_info->shared_by = shared_by;
+	matrix_info->type = type;
+
+	dev_opaque->mount_matrix_info = matrix_info;
+
+	return 0;
+}
+EXPORT_SYMBOL_NS_GPL(iio_register_mount_matrix_from_fw_ext, "IIO");
+
+/**
+ * iio_register_mount_matrix_from_fw() - register firmware provided mount matrix
+ *
+ * @dev:		device the mounting matrix is read from
+ * @indio_dev:		IIO device to associate the mount matrix with
+ * @acpi_method:	(Optional) ACPI method name
+ *
+ * New drivers are recommended to use IIO_SHARED_BY_ALL and hence this helper
+ * to register mount matrix.
+ *
+ * Read the mount matrix from firmware. A matrix provided by
+ * @acpi_method takes precedence over the "mount-matrix" property.
+ *
+ * Returns: 0 if success, or a negative error code on failure.
+ */
+int iio_register_mount_matrix_from_fw(struct device *dev, struct iio_dev *indio_dev,
+				      char *acpi_method)
+{
+	return iio_register_mount_matrix_from_fw_ext(dev, indio_dev, acpi_method,
+						     IIO_SHARED_BY_ALL,
+						     false, 0);
+}
+EXPORT_SYMBOL_NS_GPL(iio_register_mount_matrix_from_fw, "IIO");
+
 /*
  * Regular abs(LLONG_MIN) causes signed overflow, which is undefined
  * behavior. This variant avoids that by performing the computation in an
@@ -1449,6 +1537,15 @@ static ssize_t label_show(struct device *dev, struct device_attribute *attr,
 
 static DEVICE_ATTR_RO(label);
 
+static ssize_t mount_matrix_show(struct device *dev, struct device_attribute *attr,
+				 char *buf)
+{
+	struct iio_dev_opaque *iio_dev_opaque = to_iio_dev_opaque(dev_to_iio_dev(dev));
+
+	return iio_emit_mount_matrix(&iio_dev_opaque->mount_matrix_info->matrix, buf);
+}
+static DEVICE_ATTR_RO(mount_matrix);
+
 static const char * const clock_names[] = {
 	[CLOCK_REALTIME]	 	= "realtime",
 	[CLOCK_MONOTONIC]	 	= "monotonic",
@@ -1541,9 +1638,30 @@ int iio_device_register_sysfs_group(struct iio_dev *indio_dev,
 
 static DEVICE_ATTR_RW(current_timestamp_clock);
 
+static bool iio_mount_matrix_matches_channel(const struct iio_mount_matrix_info *matrix,
+					     const struct iio_chan_spec *chan)
+{
+	if (chan->channel < 0)
+		return false;
+
+	if (chan->output != matrix->output)
+		return false;
+
+	switch (matrix->shared_by) {
+	case IIO_SHARED_BY_DIR:
+		return true;
+	case IIO_SHARED_BY_TYPE:
+		return chan->type == matrix->type;
+	default:
+		return false;
+	}
+}
+
 static int iio_device_register_sysfs(struct iio_dev *indio_dev)
 {
 	struct iio_dev_opaque *iio_dev_opaque = to_iio_dev_opaque(indio_dev);
+	const struct iio_mount_matrix_info *matrix = iio_dev_opaque->mount_matrix_info;
+	const struct iio_chan_spec *matrix_chan = NULL;
 	int i, ret = 0, attrcount, attrn, attrcount_orig = 0;
 	struct iio_chan_attr *p;
 	struct attribute **attr, *clk = NULL;
@@ -1567,12 +1685,30 @@ static int iio_device_register_sysfs(struct iio_dev *indio_dev)
 			if (chan->type == IIO_TIMESTAMP)
 				clk = &dev_attr_current_timestamp_clock.attr;
 
+			if (matrix && !matrix_chan &&
+			    iio_mount_matrix_matches_channel(matrix, chan))
+				matrix_chan = chan;
+
 			ret = iio_device_add_channel_sysfs(indio_dev, chan);
 			if (ret < 0)
 				goto error_clear_attrs;
 			attrcount += ret;
 		}
 
+	if (matrix && matrix->shared_by != IIO_SHARED_BY_ALL) {
+		if (!matrix_chan) {
+			ret = -EINVAL;
+			goto error_clear_attrs;
+		}
+
+		ret = iio_device_add_chan_devattr(indio_dev, "mount_matrix",
+						  matrix_chan, mount_matrix_show,
+						  NULL, 0,
+						  matrix->shared_by);
+		if (ret)
+			goto error_clear_attrs;
+	}
+
 	if (iio_dev_opaque->event_interface)
 		clk = &dev_attr_current_timestamp_clock.attr;
 
@@ -1580,6 +1716,8 @@ static int iio_device_register_sysfs(struct iio_dev *indio_dev)
 		attrcount++;
 	if (indio_dev->label)
 		attrcount++;
+	if (matrix)
+		attrcount++;
 	if (clk)
 		attrcount++;
 
@@ -1607,6 +1745,8 @@ static int iio_device_register_sysfs(struct iio_dev *indio_dev)
 		iio_dev_opaque->chan_attr_group.attrs[attrn++] = &p->iio_attr.dev_attr.attr;
 	if (indio_dev->name)
 		iio_dev_opaque->chan_attr_group.attrs[attrn++] = &dev_attr_name.attr;
+	if (matrix && matrix->shared_by == IIO_SHARED_BY_ALL)
+		iio_dev_opaque->chan_attr_group.attrs[attrn++] = &dev_attr_mount_matrix.attr;
 	if (indio_dev->label)
 		iio_dev_opaque->chan_attr_group.attrs[attrn++] = &dev_attr_label.attr;
 	if (clk)
@@ -1657,6 +1797,8 @@ static void iio_dev_release(struct device *device)
 	lockdep_unregister_key(&iio_dev_opaque->info_exist_key);
 	lockdep_unregister_key(&iio_dev_opaque->mlock_key);
 
+	kfree(iio_dev_opaque->mount_matrix_info);
+
 	ida_free(&iio_ida, iio_dev_opaque->id);
 	kfree(iio_dev_opaque);
 }
diff --git a/include/linux/iio/iio-opaque.h b/include/linux/iio/iio-opaque.h
index 98330385e08d..ffc4a23307d5 100644
--- a/include/linux/iio/iio-opaque.h
+++ b/include/linux/iio/iio-opaque.h
@@ -31,6 +31,7 @@
  * @legacy_buffer_group:	attribute group for legacy buffer attributes group
  * @bounce_buffer:		for devices that call iio_push_to_buffers_with_ts_unaligned()
  * @bounce_buffer_size:		size of currently allocate bounce buffer
+ * @mount_matrix_info:		mounting matrix info of a device.
  * @scan_index_timestamp:	cache of the index to the timestamp
  * @clock_id:			timestamping clock posix identifier
  * @chrdev:			associated character device
@@ -64,6 +65,7 @@ struct iio_dev_opaque {
 	struct attribute_group		legacy_buffer_group;
 	void				*bounce_buffer;
 	size_t				bounce_buffer_size;
+	struct iio_mount_matrix_info	*mount_matrix_info;
 
 	unsigned int			scan_index_timestamp;
 	clockid_t			clock_id;
diff --git a/include/linux/iio/iio.h b/include/linux/iio/iio.h
index 8b3fd7673293..f7eaaf98aed4 100644
--- a/include/linux/iio/iio.h
+++ b/include/linux/iio/iio.h
@@ -135,6 +135,11 @@ struct iio_mount_matrix {
 ssize_t iio_show_mount_matrix(struct iio_dev *indio_dev, uintptr_t priv,
 			      const struct iio_chan_spec *chan, char *buf);
 int iio_read_mount_matrix(struct device *dev, struct iio_mount_matrix *matrix);
+int iio_register_mount_matrix_from_fw(struct device *dev, struct iio_dev *indio_dev,
+				      char *acpi_method);
+int iio_register_mount_matrix_from_fw_ext(struct device *dev, struct iio_dev *indio_dev,
+					  char *acpi_method, enum iio_shared_by shared_by,
+					  bool output, enum iio_chan_type type);
 
 typedef const struct iio_mount_matrix *
 	(iio_get_mount_matrix_t)(const struct iio_dev *indio_dev,

-- 
2.56.1

