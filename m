Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755696;
	b=3FFj6mGhKBDprsH4wgKCz5xO7wXIAii12To8Vd0FmShGu9DyZhaAyt0nAEY+knoAvNmd
	 WtJsD6Ub6UCxqxVadplQvHFbgNMRVc/kDj3OhXXZuX85F2/bVEuO6UGwHnO8agi70deLw
	 T4itwhw8qxB2HmiH6zlYX08NazjxH1WLbJ4cPBcPLWSLUeNsoIVCQsdZb9TKhzqn+dixn
	 bHqj9B5pEZgsmNPyDrzf2exbLfLHt3YSuQT77eV4KS+R6xrlHdKduD9evSt3XCbx3sR1u
	 4sOrHKCutfDHEDkUDJkcr4pbmG7QpKNoeTXjE1/LgJZq7OXHNiH2/Q1RGsyNPxLhwsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755696;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=PEOK/v+Y/4to4omndLpFI1PEdsaG10XMTalm0Fqe6F4=;
	b=gXwSxUGY5oCoqnWVoyiZ7/c9ec+VPb7xHgIzbkTjZIiR8drrznZhb3Q0g98t3ZzUaNOk
	 Dj3RIMTuRhRT2ZsQzJ/PXT3B5V9oITblYh/6fVuc+Krg32my27yxyhLm9m+cFNSc6rK9A
	 vriQv68i9WHrjGJ90xBLW4Nr3lLmtL2djYV+M8dpT9LnFt5vO3Im8Nf4t14urh2zeYslM
	 fjbO4loOwGU3IIzs2JmW2MUfoeg8x6PqRp+orSVU/glksBdIE04VJ5NcUzRS9UlQG4tcj
	 t59OcyOZpvXUjJEZZg7w3SyM2onCqxmoJdT2cfdMdzQVB7QKMnVPV6O7wLH9FGGrefw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W9pfuZPP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D9D606A31D
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 18:48:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W9pfuZPP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DBBA1F0092B;
	Tue,  8 Dec 2026 18:48:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796755696;
	bh=PEOK/v+Y/4to4omndLpFI1PEdsaG10XMTalm0Fqe6F4=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=W9pfuZPPsuHZ2yqAbAF9RnL2M1BSk8mLyBwck/k15nHqfE4w2RKNUUxcRqIAbRP4j
	 If6Wefk33zEuoIun0Fq7DIflhqgsoz4jvSOtQ75njCIidUzvVlUbPTA0Nh1iiHtYaw
	 bpQbFh7sKt3hQTEQDOUbiJVCmNyGEC2ctFO//KEQ7TOkxfy1FuZmtw0T1vDAGmOFG+
	 J/7FKcJAFH8F0yKeW+rciYI7OT87GhNTn38wFWBop3O24WmaFrxsDBaCa4GnESRROX
	 6Vf31DaW20iUGk5E9ij9yJUhPMPiRKFYgszwxNDsOzeiqqK/lSmGQlirNKmy2wj+wd
	 ltphrTy/XhZBA==
Date: Tue, 8 Dec 2026 12:48:15 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Soham Purkait <soham.purkait@intel.com>
Cc: intel-xe@lists.freedesktop.org, riana.tauro@intel.com,
	anshuman.gupta@intel.com, aravind.iddamsetty@linux.intel.com,
	badal.nilawar@intel.com, raag.jadav@intel.com,
	rodrigo.vivi@intel.com, Lukas Wunner <lukas@wunner.de>,
	Dave Jiang <dave.jiang@intel.com>,
	Matthew W Carlis <mattc@purestorage.com>,
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>,
	Yury Murashka <yurypm@arista.com>,
	Terry Bowman <terry.bowman@amd.com>, linux-pci@vger.kernel.org
Subject: Re: [PATCH 1/2] drm/xe/ras: Add RAS config command to downgrade AER
 uncorrectable internal error
Message-ID: <20261208184815.GA1579161@bhelgaas>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261208181821.GA1574150@bhelgaas>

[+cc others from https://lore.kernel.org/all/20261207053236.250114-2-riana.tauro@intel.com
thread for general AER handling]

On Tue, Dec 08, 2026 at 12:18:23PM -0600, Bjorn Helgaas wrote:
> On Thu, Dec 03, 2026 at 11:14:51PM +0530, Soham Purkait wrote:
> > From: Riana Tauro <riana.tauro@intel.com>
> > 
> > The driver downgrades the AER uncorrectable internal error severity of the
> > upstream switch port (USP) to non-fatal, so that errors can be handled
> > by the driver. This is done by writing the AER registers of the USP
> > directly, which is only allowed when the OS has native control of AER.
> > 
> > The OS does not have native control of AER when the platform uses firmware
> > first error handling or when native AER is disabled (pcie_ports=compat).
> > In these cases the driver cannot program the USP AER registers, so request
> > the firmware to downgrade the error instead.
> 
> IIUC the first "firmware" refers to platform firmware (doing
> firmware-first error handling), while the second "firmware" refers to
> something on the GPU itself, which is a little bit confusing.
> 
> > The firmware provides a generic configuration command to get or set
> > firmware owned RAS configuration settings. Add support for this
> > configuration command and use it to request the firmware to downgrade the
> > severity when the OS does not have native control of AER.
> 
> I guess the *GPU* firmware provides the configuration command
> (XE_SYSCTRL_CMD_RAS_CONFIG) and does the downgrade?
> 
> In "firmware owned RAS settings", I don't know if that's platform
> firmware like BIOS or the GPU firmware.
> 
> In the "!pcie_aer_is_native()" case (e.g., firmware-first handling),
> does XE_SYSCTRL_CMD_RAS_CONFIG change the architected AER
> PCI_ERR_UNCOR_SEVER and PCI_ERR_UNCOR_MASK registers internally?  If
> we read them later with lspci, do we see them changed?  If so, it
> sounds like this breaks the _OSC-based BIOS expectation that it should
> be able to see and log all errors.
> 
> If XE_SYSCTRL_CMD_RAS_CONFIG *doesn't* change the AER registers but
> instead prevents internal errors from ever being reported as AER
> errors and generating ERR_FATAL or ERR_NONFATAL Messages, I don't
> understand why you would need to check pcie_aer_is_native().  It seems
> like you would just do that unconditionally.
> 
> > Signed-off-by: Riana Tauro <riana.tauro@intel.com>
> > ---
> >  drivers/gpu/drm/xe/xe_ras.c                   | 65 +++++++++++++++++++
> >  drivers/gpu/drm/xe/xe_ras_types.h             | 58 +++++++++++++++++
> >  drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h |  2 +
> >  3 files changed, 125 insertions(+)
> > 
> > diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> > index 9415e4f45b80..a4bdd6f8125f 100644
> > --- a/drivers/gpu/drm/xe/xe_ras.c
> > +++ b/drivers/gpu/drm/xe/xe_ras.c
> > @@ -3,6 +3,7 @@
> >   * Copyright © 2026 Intel Corporation
> >   */
> >  
> > +#include <linux/aer.h>
> >  #include <linux/bitfield.h>
> >  
> >  #include <generated/xe_device_wa_oob.h>
> > @@ -496,17 +497,80 @@ static void get_offline_list(struct xe_device *xe)
> >  			      &response, sizeof(response), &response.common, false);
> >  }
> >  
> > +static inline const char *action_to_str(enum xe_ras_config_action action)
> > +{
> > +	return action == XE_RAS_CONFIG_ACTION_GET ? "get" : "set";
> > +}
> > +
> > +static int ras_config(struct xe_device *xe, enum xe_ras_config config,
> > +		      enum xe_ras_config_action action)
> > +{
> > +	struct xe_sysctrl_mailbox_command command = {0};
> > +	struct xe_ras_config_response response = {0};
> > +	struct xe_ras_config_request request = {0};
> > +	size_t len;
> > +	int ret;
> > +
> > +	request.config = config;
> > +	request.action = action;
> > +
> > +	xe_sysctrl_create_command(&command, XE_SYSCTRL_GROUP_GFSP, XE_SYSCTRL_CMD_RAS_CONFIG,
> > +				  &request, sizeof(request), &response, sizeof(response));
> > +
> > +	guard(xe_pm_runtime)(xe);
> > +	ret = xe_sysctrl_send_command(&xe->sc, &command, &len);
> > +	if (ret) {
> > +		xe_err(xe, "sysctrl: failed to %s config %u: %d\n", action_to_str(action), config,
> > +		       ret);
> > +		return ret;
> > +	}
> > +
> > +	if (len != sizeof(response)) {
> > +		xe_err(xe, "sysctrl: unexpected %s config response length %zu (expected %zu)\n",
> > +		       action_to_str(action), len, sizeof(response));
> > +		return -EIO;
> > +	}
> > +
> > +	ret = ras_status_to_errno(response.status);
> > +	if (ret) {
> > +		xe_err(xe, "sysctrl: %s config command failed with status %#x\n",
> > +		       action_to_str(action), response.status);
> > +		return ret;
> > +	}
> > +
> > +	if (response.size)
> > +		xe_dbg(xe, "[RAS]: %s config %u, data (%u bytes): %*ph\n",
> > +		       action_to_str(response.action), response.config, response.size,
> > +		       (int)min(response.size, sizeof(response.data)), response.data);
> > +
> > +	return 0;
> > +}
> > +
> >  static void ras_usp_aer_init(struct xe_device *xe)
> >  {
> >  	struct pci_dev *pdev = to_pci_dev(xe->drm.dev);
> > +	enum xe_ras_config config;
> >  	struct pci_dev *usp;
> >  	u16 aer_cap;
> >  	u32 status;
> > +	int ret;
> >  
> >  	usp = xe_pci_get_usp_dev(pdev);
> >  	if (!usp)
> >  		return;
> >  
> > +	if (!pcie_aer_is_native(usp)) {
> > +		config = XE_RAS_CONFIG_USP_AER_UNCOR_INTERNAL_NONFATAL;
> > +
> > +		ret = ras_config(xe, config, XE_RAS_CONFIG_ACTION_SET);
> > +		if (ret)
> > +			return;
> > +
> > +		/* Read the configuration */
> > +		ras_config(xe, config, XE_RAS_CONFIG_ACTION_GET);
> > +		return;
> > +	}
> > +
> >  	aer_cap = pci_find_ext_capability(usp, PCI_EXT_CAP_ID_ERR);
> >  	if (!aer_cap) {
> >  		dev_warn(&usp->dev, "AER capability unavailable\n");
> > @@ -541,6 +605,7 @@ static void ras_usp_aer_init(struct xe_device *xe)
> >  	pci_save_state(usp);
> >  	dev_dbg(&usp->dev, "Uncorrectable Internal Errors downgraded and unmasked\n");
> >  }
> > +MODULE_IMPORT_NS("CXL");
> >  
> >  static void ras_send_error_event(struct xe_device *xe, u8 severity, u8 component)
> >  {
> > diff --git a/drivers/gpu/drm/xe/xe_ras_types.h b/drivers/gpu/drm/xe/xe_ras_types.h
> > index 02d5a15f8c16..d8bd6592e19a 100644
> > --- a/drivers/gpu/drm/xe/xe_ras_types.h
> > +++ b/drivers/gpu/drm/xe/xe_ras_types.h
> > @@ -60,6 +60,30 @@ enum xe_ras_recovery_action {
> >  	XE_RAS_RECOVERY_ACTION_MAX
> >  };
> >  
> > +/**
> > + * enum xe_ras_config_action - Action requested for a config
> > + *
> > + * @XE_RAS_CONFIG_ACTION_GET: Get the current state of the config
> > + * @XE_RAS_CONFIG_ACTION_SET: Set the config
> > + * @XE_RAS_CONFIG_ACTION_MAX: Max action value
> > + */
> > +enum xe_ras_config_action {
> > +	XE_RAS_CONFIG_ACTION_GET = 0,
> > +	XE_RAS_CONFIG_ACTION_SET,
> > +	XE_RAS_CONFIG_ACTION_MAX
> > +};
> > +
> > +/**
> > + * enum xe_ras_config - RAS configuration options
> > + *
> > + * @XE_RAS_CONFIG_USP_AER_UNCOR_INTERNAL_NONFATAL: Downgrade USP AER Uncorrectable Internal Error
> > + * @XE_RAS_CONFIG_MAX: Max config value
> > + */
> > +enum xe_ras_config {
> > +	XE_RAS_CONFIG_USP_AER_UNCOR_INTERNAL_NONFATAL = 0x01,
> > +	XE_RAS_CONFIG_MAX
> > +};
> > +
> >  /**
> >   * struct xe_ras_error_common - Error fields that are common across all products
> >   */
> > @@ -526,6 +550,40 @@ struct xe_ras_set_health_response {
> >  	u32 reserved1[2];
> >  } __packed;
> >  
> > +/**
> > + * struct xe_ras_config_request - Request structure for RAS configuration
> > + */
> > +struct xe_ras_config_request {
> > +	/** @config: Config id, see &enum xe_ras_config */
> > +	u16 config;
> > +	/** @action: Action to perform, see &enum xe_ras_config_action */
> > +	u8 action;
> > +	/** @reserved: Reserved for future use */
> > +	u8 reserved;
> > +	/** @size: Bytes valid in the payload */
> > +	u32 size;
> > +	/** @data: Payload */
> > +	u32 data[16];
> > +} __packed;
> > +
> > +/**
> > + * struct xe_ras_config_response - Response structure for RAS configuration
> > + */
> > +struct xe_ras_config_response {
> > +	/** @status: Status of config operation */
> > +	u32 status;
> > +	/** @config: Config id from request, see &enum xe_ras_config */
> > +	u16 config;
> > +	/** @action: Action that was performed, see &enum xe_ras_config_action */
> > +	u8 action;
> > +	/** @reserved: Reserved for future use */
> > +	u8 reserved;
> > +	/** @size: Bytes valid in the payload */
> > +	u32 size;
> > +	/** @data: Payload */
> > +	u32 data[16];
> > +} __packed;
> > +
> >  /* Device structures */
> >  
> >  /**
> > diff --git a/drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h b/drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h
> > index 50b1d9abaf1f..cf75c21fffa1 100644
> > --- a/drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h
> > +++ b/drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h
> > @@ -38,6 +38,7 @@ enum xe_sysctrl_group {
> >   * @XE_SYSCTRL_CMD_GET_HEALTH: Retrieve gpu health
> >   * @XE_SYSCTRL_CMD_SET_HEALTH: Set gpu health
> >   * @XE_SYSCTRL_CMD_GET_INFO_QUEUE: Retrieve a chunk of info queue data
> > + * @XE_SYSCTRL_CMD_RAS_CONFIG: Get or set FW RAS configuration
> >   */
> >  enum xe_sysctrl_gfsp_cmd {
> >  	XE_SYSCTRL_CMD_GET_SOC_ERROR		= 0x01,
> > @@ -52,6 +53,7 @@ enum xe_sysctrl_gfsp_cmd {
> >  	XE_SYSCTRL_CMD_GET_HEALTH		= 0x0B,
> >  	XE_SYSCTRL_CMD_SET_HEALTH		= 0x0C,
> >  	XE_SYSCTRL_CMD_GET_INFO_QUEUE		= 0x0D,
> > +	XE_SYSCTRL_CMD_RAS_CONFIG		= 0x0E,
> >  };
> >  
> >  /**
> > -- 
> > 2.43.0
> > 
