Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647779;
	b=krQuApTVXgUPgwa7r0mO+XH2R116pZ6tOM7a/4WghZACybxFaIfgEm35/0bO6nByt6PI
	 CHqxWyE5tsxHI7H9QFpUyvknvb8tJAG7sbJ7Q5gNmvu9DTdOgGH+hFlabHPnK/o4yU+N8
	 DnKxSMMf2t9Frbs0exWKkwV1FaXDRXUP4elPq0uCZV5qg+p51SAMVbX3LoMSfEGLw43aU
	 p4+KHOQPTqPsw0FRDdnSQehvof9P+NVG+StjJCgOHpj0yEgAvyWPpuX4qxIO7YtUBlLve
	 rMyvy0FLR0sy8D/bU9xI0+pQA21HWtaE0junyz06A10tUMsNZhppgAFwawHymNPU6CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KOLGLe4pf6NtT1WTZKNo8mongAlSah80tQ04ZZPXY/M=;
	b=TJJS1gvTryQD5b7nUNrXyb5L46WKDWnnzG7l0xceLUYcr3I2fTqP03PpbmHVXzUUnfha
	 jx+EHjXTw29QGiSjLTITyawzxpleb8lW37euhQHwq7ZEX7OsxmfNvTZnJrertJTEGxTNN
	 E7BchHV/syxIXoMc0uBDMLF3yUtGxRtZYvxrOcqQZwB/8IVMGl2UHQ5W5QG9KA8csrTOp
	 hG/FYJnAOtPRpHXe+0AXKiUnyhTImVcvkS/tIz2zYl2jRSDI4k4vV6U9JWGZbDYBAdxdi
	 ve/hEfoVo7V65oEH0lRLXm6Z/3wRCOBwbqu7k2ij/s93pDuDI84MUxPm6Z/WpzOC1oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="aacIA/aS";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86175606A685
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 16:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86175606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aacIA/aS
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdd03bf9e9so5413805e9.0
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 08:22:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798647778; x=1799252578; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KOLGLe4pf6NtT1WTZKNo8mongAlSah80tQ04ZZPXY/M=;
        b=aacIA/aSrx3TW7u1oHjxrkgqwKBLhM3Z5UPE4O49XCStW3/0xhAvDp5COf//uWODhy
         pwxhuD2klZbFyq4LO+J/r+0YTfUYg7SPR00H97r9ckDTZevJzOsRdCL5UylgiBbKAGdw
         JQ1+ns2hCHfhDbvPOrp/sN0TCGrAGfdrgh6RcMcyh70lfiV1HJERWT8dCZPfCnHO7f1D
         ZKUQ6xfSKHViqBo5BZre0nuHrrZbDfHR5rJpJIdRc0fDuWeN5FX90ydCQ26KIRjkNmhC
         y3z8tj7kY0nrItqjmIwQeOF03I2Yy4+QToye/aTIseJOQyHF/rPHcSMjOIHtOV4voGAv
         JEqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798647778; x=1799252578;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KOLGLe4pf6NtT1WTZKNo8mongAlSah80tQ04ZZPXY/M=;
        b=PeeCfPEbWATvJQm7zlWPciAzYg6l2g/WMAZnYRuZSafSro86X3QcQQA02/xqE/+Mkw
         Jj/eeJpzRZ3S5ZiEo5I7oFTn14GI1S/JtEXbUG7oYM+Vxyxod5EWrbz8xvm9fhAKMXfa
         pWV3ISl3dyXt7EOoGmLIMCFulBjNqO6/ZEPlYFrJyPYXJ9BoMTeJUtQXZN2qy8VOVaR7
         Q9eXcuqZa3d+058kyJA74VprydDDFnLqgxhWYHjG5nP+Ye5nIP4lvcg53OcFRkdEW1CA
         WLtEoibPffbQKTu8jg2B/pG2Malu2VX+2A/HVzdsU9xo6/6Mh7SZ2r/nIqOziRQDLj/U
         ZjtA==
X-Forwarded-Encrypted: i=1; AL+hErFzQkqJKrZMOYRpMl5vKNjSAK1g8P6Iao39nizF3rv/ur3qAZ+rR+cKdlez8tL4GoVTpvs8DlfEOkc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5BmgHcVbwgArYaUCF6xlKSpBEhTU0FfyP2rSgwgOB1SqYjdar
	ml6YPt/KhEE9BwgmDqyH8JDd9k6S4Upv6iukdP2UFyLrLx8c223mgjhN
X-Gm-Gg: AZFdTZesr6rsBdiHPEEibN2JFWUiHfabntCgXyAxzG9VSBdNVKkjUrf1jyoi5JWewrO
	uptZOLg1Q9Usa/SsSUFWXvrj3WQabVMZtAmiqzNRpQtpG05qPoqyKfmo7yKh4RNdh6b0vlu/MOM
	gbEy8LP7norrzLmTp1mi1aF5M1TRq9iogNSpXjuLHtURnc0a75ExTHK4vyhnp8oOZuj+J0bacF5
	IA2HwsefcoInuSBbTrO01DqNHp2o8LE3bcesBknKq1eFtnmnAyMeaIzz2bc57I5TOJ1C0wmGt0l
	Y7AaaCkPIAOXwMjENA/nqRn7zZzp6FNX1S8AVc3YEQcvKwm+JXr4oxlQDhd869XqYTwsaIOs3ke
	M1f4SbHcZ0IQR3W38wvPiUngOdV+mNFWmob4qxMyI9dBpRFRM+EMh0C6GFkM9enHRQqW2h0peDb
	5UcYQy9KkUqvhqSE7DK0vQTiTP5n1mflfMHLaDonRfbUlcYDP+Oq4FR+J5XAVcBiFiXSL7TRtKp
	+VYm2YeDHX9cW31i7G/Vt4tCA7XfK8Fiyk5GZ2ON8ueRTeAWFI1ObHSsPAtU86MIrH2mwq3f0fV
	jYjZbZJY43FruVF7eXvHOMIjQaopg/KRlVP8cY/Ncnjiyjjd0GB4LLaxj9QN7YTm4bUePtC51lt
	8BYhp2HRwP1D94TaMchOVQL1lqOw2092Qc7BDMyFqI0636CMgeFgsSMY=
X-Received: by 2002:a05:600c:215a:b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bdcf8934bfmr309228725e9.1.1798647777698;
        Wed, 30 Dec 2026 08:22:57 -0800 (PST)
Received: from aether.tail04ad90.ts.net ([151.135.219.163])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm64403966f8f.6.2026.12.30.08.22.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:22:57 -0800 (PST)
From: =?UTF-8?q?Yi=C4=9Fit=20Turan?= <yigitturan29@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org,
	=?UTF-8?q?Yi=C4=9Fit=20Turan?= <yigitturan29@gmail.com>
Subject: [PATCH] HID: sensor: custom: Fix out-of-bounds access in sysfs attributes
Date: Wed, 30 Dec 2026 19:22:54 +0300
Message-ID: <20261230162254.494795-1-yigitturan29@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The custom sensor sysfs groups are named "input-<index>-<usage>" and
"feature-<index>-<usage>", where <index> is the index of the field in its
HID report. show_value() and store_value() parse it back from the
attribute name and use it as an index into sensor_inst->fields[]. That
array only has the fields in the collection of this sensor, taken from all
reports, so the two indexes differ when:

 - a report has fields of more than one sensor. The first field of the
   second sensor has a non-zero index, and the access can be beyond the
   end of the array.

 - a sensor uses more than one report ID of the same type. The index
   restarts at 0 for each report, so the attributes of the second report
   show the properties of the first one, and a write to a feature value is
   sent to the wrong report.

The attributes are world-readable. Reading the "minimum" attribute of a
custom sensor that shares its input report with another sensor gives:

  BUG: KASAN: slab-out-of-bounds in show_value+0xb05/0xb50
  Read of size 4 at addr ffff888004ec0640 by task python3/57

Look up the field that embeds the device attribute instead of computing
its position from the name. The sysfs attribute names are unchanged.
input_field_count has no users left, so remove it.

Fixes: 4a7de0519df5 ("HID: sensor: Custom and Generic sensor support")
Cc: stable@vger.kernel.org
Signed-off-by: Yiğit Turan <yigitturan29@gmail.com>
---
Found by code review, not on real hardware. Tested in QEMU with KASAN and
lockdep on virtual uhid devices, for both cases above: without the patch
the attributes are wrong and KASAN reports the read, with it all values
match the report descriptor and there is no report.

Tool use: the bug was found, and the patch and the test were written, with
the help of Claude (an AI assistant).

 drivers/hid/hid-sensor-custom.c | 60 +-
 1 file changed, 41 insertions(+), 19 deletions(-)

diff --git a/drivers/hid/hid-sensor-custom.c b/drivers/hid/hid-sensor-custom.c
--- a/drivers/hid/hid-sensor-custom.c
+++ b/drivers/hid/hid-sensor-custom.c
@@ -46,7 +46,6 @@ struct hid_sensor_custom {
 	struct hid_sensor_hub_callbacks callbacks;
 	int sensor_field_count;
 	struct hid_sensor_custom_field *fields;
-	int input_field_count;
 	int input_report_size;
 	int input_report_recd_size;
 	bool input_skip_sample;
@@ -278,12 +277,34 @@ static const struct attribute_group enab
 	.attrs = enable_sensor_attrs,
 };
 
+/*
+ * The index in an attribute name is the index of the field in its report. It is
+ * not an index into sensor_inst->fields[], which only has the fields of this
+ * sensor, from all of its reports. So look up the field that embeds @attr.
+ */
+static struct hid_sensor_custom_field *
+hid_sensor_custom_attr_to_field(struct hid_sensor_custom *sensor_inst,
+				struct device_attribute *attr)
+{
+	int i, j;
+
+	for (i = 0; i < sensor_inst->sensor_field_count; ++i) {
+		for (j = 0; j < HID_CUSTOM_MAX_CORE_ATTRS; ++j) {
+			if (attr == &sensor_inst->fields[i].sd_attrs[j])
+				return &sensor_inst->fields[i];
+		}
+	}
+
+	return NULL;
+}
+
 static ssize_t show_value(struct device *dev, struct device_attribute *attr,
 			  char *buf)
 {
 	struct hid_sensor_custom *sensor_inst = dev_get_drvdata(dev);
 	struct hid_sensor_hub_attribute_info *attribute;
-	int index, usage, field_index;
+	struct hid_sensor_custom_field *field;
+	int index, usage;
 	char name[HID_CUSTOM_NAME_LENGTH];
 	bool feature = false;
 	bool input = false;
@@ -292,19 +313,21 @@ static ssize_t show_value(struct device
 	if (sscanf(attr->attr.name, "feature-%x-%x-%s", &index, &usage,
 		   name) == 3) {
 		feature = true;
-		field_index = index + sensor_inst->input_field_count;
 	} else if (sscanf(attr->attr.name, "input-%x-%x-%s", &index, &usage,
 		   name) == 3) {
 		input = true;
-		field_index = index;
 	} else
 		return -EINVAL;
 
+	field = hid_sensor_custom_attr_to_field(sensor_inst, attr);
+	if (!field)
+		return -EINVAL;
+	attribute = &field->attribute;
+
 	if (!strncmp(name, "value", strlen("value"))) {
 		u32 report_id;
 		int ret;
 
-		attribute = &sensor_inst->fields[field_index].attribute;
 		report_id = attribute->report_id;
 		if (feature) {
 			u8 values[HID_CUSTOM_MAX_FEATURE_BYTES];
@@ -357,17 +380,15 @@ static ssize_t show_value(struct device
 						usage, report_id,
 						SENSOR_HUB_SYNC, false);
 	} else if (!strncmp(name, "units", strlen("units")))
-		value = sensor_inst->fields[field_index].attribute.units;
+		value = attribute->units;
 	else if (!strncmp(name, "unit-expo", strlen("unit-expo")))
-		value = sensor_inst->fields[field_index].attribute.unit_expo;
+		value = attribute->unit_expo;
 	else if (!strncmp(name, "size", strlen("size")))
-		value = sensor_inst->fields[field_index].attribute.size;
+		value = attribute->size;
 	else if (!strncmp(name, "minimum", strlen("minimum")))
-		value = sensor_inst->fields[field_index].attribute.
-							logical_minimum;
+		value = attribute->logical_minimum;
 	else if (!strncmp(name, "maximum", strlen("maximum")))
-		value = sensor_inst->fields[field_index].attribute.
-							logical_maximum;
+		value = attribute->logical_maximum;
 	else if (!strncmp(name, "name", strlen("name"))) {
 		struct hid_custom_usage_desc *usage_desc;
 
@@ -389,14 +410,17 @@ static ssize_t store_value(struct device
 			   const char *buf, size_t count)
 {
 	struct hid_sensor_custom *sensor_inst = dev_get_drvdata(dev);
-	int index, field_index, usage;
+	struct hid_sensor_custom_field *field;
+	int index, usage;
 	char name[HID_CUSTOM_NAME_LENGTH];
 	int value, ret;
 
 	if (sscanf(attr->attr.name, "feature-%x-%x-%s", &index, &usage,
-		   name) == 3) {
-		field_index = index + sensor_inst->input_field_count;
-	} else
+		   name) != 3)
+		return -EINVAL;
+
+	field = hid_sensor_custom_attr_to_field(sensor_inst, attr);
+	if (!field)
 		return -EINVAL;
 
 	if (!strncmp(name, "value", strlen("value"))) {
@@ -405,8 +429,7 @@ static ssize_t store_value(struct device
 		if (kstrtoint(buf, 0, &value) != 0)
 			return -EINVAL;
 
-		report_id = sensor_inst->fields[field_index].attribute.
-								report_id;
+		report_id = field->attribute.report_id;
 		ret = sensor_hub_set_feature(sensor_inst->hsdev, report_id,
 					     index, sizeof(value), &value);
 		if (ret)
@@ -516,7 +539,6 @@ static int hid_sensor_custom_add_field(s
 			 sizeof(sensor_field->group_name),
 			 "input-%x-%x", sensor_field->attribute.index,
 			 sensor_field->attribute.attrib_id);
-		sensor_inst->input_field_count++;
 		sensor_inst->input_report_size += (field->report_size *
 						   field->report_count) / 8;
 	}
