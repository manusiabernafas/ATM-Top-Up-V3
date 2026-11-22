<div class="col-md-7 col-xl-7 col-12">
        <div class="card">
            <div class="card-header">
                <h5 class="card-title">
                    <i class="mdi mdi-numeric-1-box-multiple-outline text-primary"></i> Masukkan User ID & Server ID
                </h5>
            </div>
            <div class="card-body">
                <div class="row">
                    <div class="col-6">
                       <label style="margin-bottom: 8px;">User ID</label>
                        <input type="text" class="form-control" id="target" name="target" placeholder="User ID" required="">
                    </div>
                    <div class="col-6">
                        <label style="margin-bottom: 8px;">Server ID</label>
                        <select class="form-control" name="server" id="server">
                            <option value="Asia">Asia</option>
                            <option value="America">Amerika</option>
                            <option value="Europe">Europa</option>
                            <option value="TW_HK_MO">TW,HK,MO</option>
                        </select>
                    </div>
                </div>
                <button class="btn btn-outline-primary btn-sm mt-2" style="background:#7367F0;color:#fff;" type="button" onclick="btn_petunjuk();">Petunjuk</button>
            </div>
        </div>